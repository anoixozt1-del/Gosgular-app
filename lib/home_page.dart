import 'package:flutter/material.dart';

import 'data.dart';
import 'theme.dart';

/// Bottom navigation host.
class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeTab(onOpen: (i) => setState(() => _index = i)),
      const PoemsTab(),
      const InfoTab(
        icon: Icons.person_rounded,
        title: 'Awtor',
        text: 'Awtor barada maglumat şu ýerde görkeziler.',
      ),
      const InfoTab(
        icon: Icons.apps_rounded,
        title: 'App',
        text: 'Programma barada maglumat şu ýerde görkeziler.',
      ),
      const InfoTab(
        icon: Icons.code_rounded,
        title: 'Programmist',
        text: 'Programmist barada maglumat şu ýerde görkeziler.',
      ),
    ];

    return Scaffold(
      extendBody: false,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(key: ValueKey(_index), child: pages[_index]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Baş sahypa'),
          NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Goşgy'),
          NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Awtor'),
          NavigationDestination(
              icon: Icon(Icons.apps_outlined),
              selectedIcon: Icon(Icons.apps_rounded),
              label: 'App'),
          NavigationDestination(
              icon: Icon(Icons.code_rounded),
              selectedIcon: Icon(Icons.code_rounded),
              label: 'Programmist'),
        ],
      ),
    );
  }
}

/// Home page.
class HomeTab extends StatelessWidget {
  final ValueChanged<int> onOpen;
  const HomeTab({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: _Hero()),
        SliverToBoxAdapter(
          child: _SectionHeader(
            title: 'Saýlanan goşgular',
            action: 'Hemmesi',
            onTap: () => onOpen(1),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: poems.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) => _FeaturedCard(poem: poems[i]),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
            child: Text('Gysgaça', style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.list(children: [
            _InfoCard(
              icon: Icons.person_rounded,
              title: 'Awtor barada',
              subtitle: 'Awtor bilen tanyş boluň',
              onTap: () => onOpen(2),
            ),
            _InfoCard(
              icon: Icons.apps_rounded,
              title: 'App barada',
              subtitle: 'Programmanyň mümkinçilikleri',
              onTap: () => onOpen(3),
            ),
            _InfoCard(
              icon: Icons.code_rounded,
              title: 'Programmist barada',
              subtitle: 'Programmany dörediji barada',
              onTap: () => onOpen(4),
            ),
          ]),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final top = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24, top + 24, 24, 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.accent, Color(0xFFFFEBCB), Colors.white],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -10,
            child: Icon(Icons.auto_stories_rounded,
                size: 130, color: Colors.white.withValues(alpha: 0.55)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Salam, okyjy',
                    style: text.labelLarge
                        ?.copyWith(color: AppTheme.accentDeep)),
              ),
              const SizedBox(height: 18),
              Text('Goşgular\ndünýäsi',
                  style: text.displaySmall?.copyWith(
                      fontWeight: FontWeight.w800, height: 1.1)),
              const SizedBox(height: 10),
              Text('Her gün täze setirler, täze duýgular.',
                  style: text.bodyLarge),
              const SizedBox(height: 22),
              SearchBar(
                hintText: 'Goşgy ýa-da awtor gözle',
                leading: const Icon(Icons.search_rounded),
                elevation: const WidgetStatePropertyAll(0),
                backgroundColor:
                    const WidgetStatePropertyAll(Colors.white),
                padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 16)),
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.format_quote_rounded,
                          color: AppTheme.accentDeep),
                      const SizedBox(width: 6),
                      Text('Günüň goşgusy',
                          style: text.labelLarge?.copyWith(
                              color: AppTheme.accentDeep,
                              fontWeight: FontWeight.w700)),
                    ]),
                    const SizedBox(height: 8),
                    Text(poems.first.excerpt,
                        style: text.titleMedium?.copyWith(height: 1.5)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback onTap;
  const _SectionHeader(
      {required this.title, required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 26, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700)),
          ),
          TextButton(onPressed: onTap, child: Text(action)),
        ],
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Poem poem;
  const _FeaturedCard({required this.poem});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SizedBox(
      width: 230,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppTheme.accent,
                    child: const Icon(Icons.favorite_rounded,
                        size: 16, color: AppTheme.ink),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(poem.title,
                        style: text.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                  ),
                ]),
                const SizedBox(height: 12),
                Expanded(
                  child: Text(poem.excerpt,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(height: 1.5)),
                ),
                Text(poem.author,
                    style: text.labelMedium
                        ?.copyWith(color: AppTheme.accentDeep)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _InfoCard(
      {required this.icon,
      required this.title,
      required this.subtitle,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: AppTheme.accent,
            child: Icon(icon, color: AppTheme.ink),
          ),
          title: Text(title,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right_rounded),
        ),
      ),
    );
  }
}

class PoemsTab extends StatelessWidget {
  const PoemsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: poems.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => Card(
          child: ListTile(
            contentPadding: const EdgeInsets.all(18),
            title: Text(poems[i].title,
                style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(poems[i].excerpt),
            ),
          ),
        ),
      ),
    );
  }
}

class InfoTab extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  const InfoTab(
      {super.key, required this.icon, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: AppTheme.accent,
                child: Icon(icon, size: 44, color: AppTheme.ink),
              ),
              const SizedBox(height: 20),
              Text(title,
                  style: t.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(text, textAlign: TextAlign.center, style: t.bodyLarge),
            ],
          ),
        ),
      ),
    );
  }
}
