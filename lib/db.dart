import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'data.dart';

/// Must match `PRAGMA user_version` inside assets/poems.db.
/// Raise it (in both places) whenever you change the bundled poems.
const int kContentVersion = 2;

class PoemDb {
  static Database? _content;
  static Database? _user;

  /// Poems/authors database (copied from assets, replaced when version rises).
  static Future<Database> get content async {
    if (_content != null) return _content!;

    final dir = await getDatabasesPath();
    final path = join(dir, 'poems.db');

    var needCopy = !await File(path).exists();
    if (!needCopy) {
      final old = await openDatabase(path, readOnly: true);
      final v = await old.getVersion();
      await old.close();
      needCopy = v < kContentVersion;
    }

    if (needCopy) {
      await Directory(dirname(path)).create(recursive: true);
      final data = await rootBundle.load('assets/poems.db');
      await File(path).writeAsBytes(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        flush: true,
      );
    }

    _content = await openDatabase(path, readOnly: true);
    return _content!;
  }

  /// User data (favourites) lives apart so updates never erase it.
  static Future<Database> get user async {
    if (_user != null) return _user!;
    final dir = await getDatabasesPath();
    _user = await openDatabase(
      join(dir, 'user.db'),
      version: 1,
      onCreate: (db, _) =>
          db.execute('CREATE TABLE favs(poem_id INTEGER PRIMARY KEY)'),
    );
    return _user!;
  }

  static Future<List<Author>> authors() async {
    final d = await content;
    final rows = await d.query('authors', orderBy: 'last_name, first_name');
    return rows.map(Author.fromMap).toList();
  }

  static Future<List<Poem>> poems(Map<int, Author> byId) async {
    final d = await content;
    final rows = await d.query('poems', orderBy: 'id');
    final list = <Poem>[];
    for (final r in rows) {
      final a = byId[r['author_id'] as int];
      if (a == null) continue;
      list.add(Poem(
        id: r['id'] as int,
        title: r['title'] as String,
        text: r['text'] as String,
        author: a,
      ));
    }
    return list;
  }

  static Future<Set<int>> favIds() async {
    final d = await user;
    final rows = await d.query('favs');
    return rows.map((r) => r['poem_id'] as int).toSet();
  }

  static Future<void> addFav(int id) async {
    final d = await user;
    await d.insert('favs', {'poem_id': id},
        conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  static Future<void> removeFav(int id) async {
    final d = await user;
    await d.delete('favs', where: 'poem_id = ?', whereArgs: [id]);
  }
}
