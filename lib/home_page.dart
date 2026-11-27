import 'package:flutter/material.dart';

import 'data.dart';
import 'theme.dart';
import 'widgets.dart';

class HomeTab extends StatefulWidget {
  final ValueChanged<Poem> onOpenPoem;
  final ValueChanged<int> onTab;
  const HomeTab({super.key, required this.onOpenPoem, required this.onTab});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final _ctrl = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _clear() {
    _ctrl.clear();
    setState(() => _q = '');
    FocusScope.of(context).unfocus();
  }

  void _open(Poem p) {
    FocusScope.of(context).unfocus();
    widget.onOpenPoem(p);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Store.i,
      builder: (context, _) {
        final searching = _q.trim().isNotEmpty;
        return CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: _Hero(
                controller: _ctrl,
                searching: searching,
                daily: Store.i.dailyPick(),
                onChanged: (v) => setState(() => _q = v),
                onClear: _clear,
                onOpenDaily: _open,
              ),
            ),
            if (searching) ..._searchSlivers() else ..._homeSlivers(),
          ],
        );
      },
    );
  }

  List<Widget> _searchSlivers() {
    final t = Theme.of(context).textTheme;
    final results = Store.i.search(_q);
    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Text(
            results.isEmpty
                ? 'Hiç zat tapylmady.'
                : 'Tapylan goşgular (${results.length})',
            style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        sliver: SliverList.separated(
          itemCount: results.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, i) => Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: () => _open(results[i]),
              leading: AuthorAvatar(author: results[i].author, radius: 22),
              title: Text(results[i].title,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(results[i].author.fullName),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
        ),
      ),
    ];
  }

  List<Widget> _homeSlivers() {
    final t = Theme.of(context).textTheme;
    final favs = Store.i.favourites;
    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
          child: Text('Halanan goşgular',
              style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        ),
      ),
      if (favs.isEmpty)
        const SliverToBoxAdapter(child: _EmptyFavs())
      else
        SliverToBoxAdapter(
          child: SizedBox(
            height: 232,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: favs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) =>
                  _FavCard(poem: favs[i], onOpen: () => _open(favs[i])),
            ),
          ),
        ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
          child: Text('Gysgaça',
              style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverList.list(children: [
          _InfoCard(
            icon: Icons.groups_rounded,
            title: 'Awtorlar',
            subtitle: 'Awtorlar we olaryň goşgulary',
            onTap: () => widget.onTab(1),
          ),
          _InfoCard(
            icon: Icons.code_rounded,
            title: 'Programmist barada',
            subtitle: 'Programmany dörediji barada',
            onTap: () => widget.onTab(2),
          ),
        ]),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ];
  }
}

class _Hero extends StatelessWidget {
  final TextEditingController controller;
  final bool searching;
  final DailyPick? daily;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final ValueChanged<Poem> onOpenDaily;

  const _Hero({
    required this.controller,
    required this.searching,
    required this.daily,
    required this.onChanged,
    required this.onClear,
    required this.onOpenDaily,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final top = MediaQuery.paddingOf(context).top;
    const anim = Duration(milliseconds: 250);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24, top + 24, 24, 28),
      decoration: const BoxDecoration(
        gradient: softGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -12,
            top: -8,
            child: AnimatedOpacity(
              duration: anim,
              opacity: searching ? 0 : 1,
              child: Icon(Icons.auto_stories_rounded,
                  size: 130, color: Colors.white.withValues(alpha: 0.55)),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedSize(
                duration: anim,
                alignment: Alignment.topLeft,
                child: searching
                    ? const SizedBox(width: double.infinity)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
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
                        ],
                      ),
              ),
              SearchBar(
                controller: controller,
                hintText: 'Goşgy ýa-da awtor gözle',
                leading: const Icon(Icons.search_rounded),
                trailing: [
                  if (searching)
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: onClear,
                    ),
                ],
                onChanged: onChanged,
                elevation: const WidgetStatePropertyAll(0),
                backgroundColor: const WidgetStatePropertyAll(Colors.white),
                padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 16)),
              ),
              AnimatedSize(
                duration: anim,
                alignment: Alignment.topLeft,
                child: (searching || daily == null)
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        padding: const EdgeInsets.only(top: 22),
                        child: _DailyCard(pick: daily!, onTap: onOpenDaily),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DailyCard extends StatelessWidget {
  final DailyPick pick;
  final ValueChanged<Poem> onTap;
  const _DailyCard({required this.pick, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Material(
      color: Colors.white.withValues(alpha: 0.75),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onTap(pick.poem),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: SizedBox(
            width: double.infinity,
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
                Text(pick.line,
                    style: text.titleMedium?.copyWith(height: 1.5)),
                const SizedBox(height: 10),
                Text('${pick.poem.title} · ${pick.poem.author.fullName}',
                    style: text.labelMedium?.copyWith(
                        color: AppTheme.accentDeep,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyFavs extends StatelessWidget {
  const _EmptyFavs();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppTheme.cream,
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Row(
          children: [
            Icon(Icons.favorite_border_rounded, color: AppTheme.accentDeep),
            SizedBox(width: 12),
            Expanded(child: Text('Entek halan goşgyňyz ýok.')),
          ],
        ),
      ),
    );
  }
}

class _FavCard extends StatelessWidget {
  final Poem poem;
  final VoidCallback onOpen;
  const _FavCard({required this.poem, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SizedBox(
      width: 250,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: AppTheme.accent,
                    child: Icon(Icons.favorite_rounded,
                        size: 16, color: AppTheme.ink),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(poem.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                  ),
                ]),
                const SizedBox(height: 12),
                Expanded(
                  child: Text(poem.preview,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(height: 1.5)),
                ),
                Text('Dowamyny oka...',
                    style: text.labelLarge?.copyWith(
                        color: AppTheme.accentDeep,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(poem.author.fullName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelMedium),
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
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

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
