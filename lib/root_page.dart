import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'authors_page.dart';
import 'data.dart';
import 'home_page.dart';
import 'poem_page.dart';
import 'programmer_page.dart';
import 'theme.dart';

/// Shell: persistent bottom bar + one Navigator per tab.
class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _tab = 0; // 0 home, 1 authors, 2 programmer
  final _navKeys = List.generate(3, (_) => GlobalKey<NavigatorState>());

  @override
  void initState() {
    super.initState();
    Store.i.load();
  }

  Widget _root(int i) {
    switch (i) {
      case 0:
        return HomeTab(onOpenPoem: _openPoem, onTab: _selectTab);
      case 1:
        return const AuthorsPage();
      default:
        return const ProgrammerPage();
    }
  }

  void _selectTab(int i) {
    if (i == _tab) {
      _navKeys[i].currentState?.popUntil((r) => r.isFirst);
    } else {
      setState(() => _tab = i);
    }
  }

  /// Opens the poem inside its author's section (Awtorlar tab).
  void _openPoem(Poem p) {
    setState(() => _tab = 1);
    final nav = _navKeys[1].currentState!;
    nav.popUntil((r) => r.isFirst);
    nav.push(MaterialPageRoute(builder: (_) => AuthorPage(author: p.author)));
    nav.push(MaterialPageRoute(builder: (_) => PoemPage(poem: p)));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        final nav = _navKeys[_tab].currentState!;
        if (nav.canPop()) {
          nav.pop();
        } else if (_tab != 0) {
          setState(() => _tab = 0);
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _tab,
          children: [
            for (var i = 0; i < 3; i++)
              Navigator(
                key: _navKeys[i],
                onGenerateRoute: (_) =>
                    MaterialPageRoute(builder: (_) => _root(i)),
              ),
          ],
        ),
        bottomNavigationBar: _BottomBar(index: _tab, onTap: _selectTab),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const _BottomBar({required this.index, required this.onTap});

  static const double _barH = 66;
  static const double _lift = 24;
  static const double _circle = 76;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.paddingOf(context).bottom;

    return SizedBox(
      height: _barH + _lift + inset,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: _barH + inset,
            child: Container(
              padding: EdgeInsets.only(bottom: inset),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(28)),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accent.withValues(alpha: 0.7),
                    blurRadius: 18,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _SideItem(
                      icon: Icons.home_outlined,
                      activeIcon: Icons.home_rounded,
                      label: 'Baş sahypa',
                      selected: index == 0,
                      onTap: () => onTap(0),
                    ),
                  ),
                  const SizedBox(width: _circle + 12),
                  Expanded(
                    child: _SideItem(
                      icon: Icons.code_rounded,
                      activeIcon: Icons.code_rounded,
                      label: 'Programmist',
                      selected: index == 2,
                      onTap: () => onTap(2),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: _CenterButton(
                size: _circle,
                selected: index == 1,
                onTap: () => onTap(1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SideItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _SideItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const StadiumBorder(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            decoration: BoxDecoration(
              color: selected ? AppTheme.accent : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(selected ? activeIcon : icon, color: AppTheme.ink),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
              color: AppTheme.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class _CenterButton extends StatelessWidget {
  final double size;
  final bool selected;
  final VoidCallback onTap;
  const _CenterButton(
      {required this.size, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppTheme.accent : const Color(0xFFFFF1D6),
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withValues(alpha: selected ? 0.9 : 0.5),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.groups_rounded, size: 28, color: AppTheme.ink),
              SizedBox(height: 2),
              Text(
                'Awtorlar',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
