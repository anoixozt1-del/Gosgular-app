import 'package:flutter/foundation.dart';

import 'db.dart';

class Author {
  final int id;
  final String firstName;
  final String lastName;
  final String? photo;
  final String bio;

  const Author({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.photo,
    this.bio = '',
  });

  String get fullName => '$firstName $lastName'.trim();

  String get initials {
    final a = firstName.isEmpty ? '' : firstName[0];
    final b = lastName.isEmpty ? '' : lastName[0];
    return (a + b).toUpperCase();
  }

  factory Author.fromMap(Map<String, Object?> m) => Author(
        id: m['id'] as int,
        firstName: m['first_name'] as String,
        lastName: (m['last_name'] as String?) ?? '',
        photo: m['photo'] as String?,
        bio: (m['bio'] as String?) ?? '',
      );
}

class Poem {
  final int id;
  final String title;
  final String text;
  final Author author;

  const Poem({
    required this.id,
    required this.title,
    required this.text,
    required this.author,
  });

  List<String> get lines => text
      .split('\n')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  /// First two lines followed by "..."
  String get preview {
    final head = lines.take(2).join('\n').replaceAll(RegExp(r'[.,;:!?\s]+$'), '');
    return '$head...';
  }
}

typedef DailyPick = ({Poem poem, String line});

String _norm(String s) {
  const map = {
    'ä': 'a', 'ç': 'c', 'ň': 'n', 'ö': 'o',
    'ş': 's', 'ü': 'u', 'ý': 'y', 'ž': 'z',
  };
  final b = StringBuffer();
  for (final r in s.toLowerCase().runes) {
    final ch = String.fromCharCode(r);
    b.write(map[ch] ?? ch);
  }
  return b.toString();
}

/// App-wide data holder.
class Store extends ChangeNotifier {
  Store._();
  static final Store i = Store._();

  List<Author> authors = [];
  List<Poem> poems = [];
  final Set<int> favIds = {};
  bool loaded = false;

  Future<void> load() async {
    authors = await PoemDb.authors();
    final byId = {for (final a in authors) a.id: a};
    poems = await PoemDb.poems(byId);
    favIds
      ..clear()
      ..addAll(await PoemDb.favIds());
    loaded = true;
    notifyListeners();
  }

  List<Poem> get favourites =>
      poems.where((p) => favIds.contains(p.id)).toList();

  bool isFav(Poem p) => favIds.contains(p.id);

  Future<void> toggleFav(Poem p) async {
    if (favIds.contains(p.id)) {
      favIds.remove(p.id);
      notifyListeners();
      await PoemDb.removeFav(p.id);
    } else {
      favIds.add(p.id);
      notifyListeners();
      await PoemDb.addFav(p.id);
    }
  }

  List<Poem> poemsOf(Author a) {
    final list = poems.where((p) => p.author.id == a.id).toList();
    list.sort((x, y) => x.title.toLowerCase().compareTo(y.title.toLowerCase()));
    return list;
  }

  /// Search by poem title or author name (works without Turkmen letters too).
  List<Poem> search(String query) {
    final q = _norm(query.trim());
    if (q.isEmpty) return [];
    return poems
        .where((p) =>
            _norm(p.title).contains(q) || _norm(p.author.fullName).contains(q))
        .toList();
  }

  /// A different author's poem line every day.
  DailyPick? dailyPick() {
    if (poems.isEmpty) return null;

    final groups = <int, List<Poem>>{};
    for (final p in poems) {
      groups.putIfAbsent(p.author.id, () => []).add(p);
    }
    final keys = groups.keys.toList()..sort();
    final order = <Poem>[];
    for (var r = 0; order.length < poems.length; r++) {
      for (final k in keys) {
        final g = groups[k]!;
        if (r < g.length) order.add(g[r]);
      }
    }

    final now = DateTime.now();
    final day = DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(2024))
        .inDays;
    final poem = order[day % order.length];
    final lines = poem.lines;
    final line = lines.isEmpty ? '' : lines[(day ~/ order.length) % lines.length];
    return (poem: poem, line: line);
  }
}
