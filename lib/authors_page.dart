import 'package:flutter/material.dart';

import 'data.dart';
import 'poem_page.dart';
import 'theme.dart';
import 'widgets.dart';

class AuthorsPage extends StatelessWidget {
  const AuthorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListenableBuilder(
        listenable: Store.i,
        builder: (context, _) {
          final authors = Store.i.authors;
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SoftHeader(
                  title: 'Awtorlar',
                  subtitle: '${authors.length} awtor',
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                sliver: SliverGrid.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: authors.length,
                  itemBuilder: (_, i) => _AuthorCard(author: authors[i]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AuthorCard extends StatelessWidget {
  final Author author;
  const _AuthorCard({required this.author});

  @override
  Widget build(BuildContext context) {
    final count = Store.i.poemsOf(author).length;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => AuthorPage(author: author)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AuthorAvatar(author: author, radius: 38),
              const SizedBox(height: 12),
              Text(
                author.fullName,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 15),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.cream,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text('$count goşgy',
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.accentDeep)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthorPage extends StatelessWidget {
  final Author author;
  const AuthorPage({super.key, required this.author});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final poems = Store.i.poemsOf(author);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                  8, MediaQuery.paddingOf(context).top + 4, 8, 18),
              decoration: const BoxDecoration(
                gradient: softGradient,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle),
                    child: AuthorAvatar(author: author, radius: 42),
                  ),
                  const SizedBox(height: 10),
                  Text(author.fullName,
                      textAlign: TextAlign.center,
                      style:
                          t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text('${poems.length} goşgy', style: t.bodyMedium),
                ],
              ),
            ),
            const TabBar(
              labelColor: AppTheme.ink,
              indicatorColor: AppTheme.accentDeep,
              labelStyle: TextStyle(fontWeight: FontWeight.w800),
              tabs: [
                Tab(text: 'Goşgular'),
                Tab(text: 'Awtor barada'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _PoemList(poems: poems),
                  _About(author: author),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PoemList extends StatelessWidget {
  final List<Poem> poems;
  const _PoemList({required this.poems});

  @override
  Widget build(BuildContext context) {
    if (poems.isEmpty) {
      return const Center(child: Text('Bu awtoryň goşgusy entek ýok.'));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: poems.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) => Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
          leading: const Icon(Icons.menu_book_rounded,
              color: AppTheme.accentDeep),
          title: Text(poems[i].title,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => PoemPage(poem: poems[i])),
          ),
        ),
      ),
    );
  }
}

class _About extends StatelessWidget {
  final Author author;
  const _About({required this.author});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            child: Text(
              author.bio.isEmpty ? 'Maglumat entek goşulmady.' : author.bio,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(height: 1.6),
            ),
          ),
        ),
      ),
    );
  }
}
