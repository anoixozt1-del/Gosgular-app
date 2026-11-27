import 'package:flutter/material.dart';

import 'data.dart';
import 'theme.dart';

class PoemPage extends StatelessWidget {
  final Poem poem;
  const PoemPage({super.key, required this.poem});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.accent.withValues(alpha: 0.6), Colors.white],
            stops: const [0, 0.45],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const Spacer(),
                    ListenableBuilder(
                      listenable: Store.i,
                      builder: (context, _) {
                        final fav = Store.i.isFav(poem);
                        return IconButton(
                          tooltip: 'Halanan goşgular',
                          icon: Icon(
                            fav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: AppTheme.accentDeep,
                          ),
                          onPressed: () => Store.i.toggleFav(poem),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                  child: Column(
                    children: [
                      Text(poem.title,
                          textAlign: TextAlign.center,
                          style: t.headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              width: 36, height: 3, color: AppTheme.accent),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(Icons.local_florist_rounded,
                                size: 18, color: AppTheme.accentDeep),
                          ),
                          Container(
                              width: 36, height: 3, color: AppTheme.accent),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 22, vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                              color: AppTheme.accent.withValues(alpha: 0.8)),
                        ),
                        child: SelectableText(
                          poem.text,
                          textAlign: TextAlign.center,
                          style: t.titleMedium?.copyWith(
                              fontSize: 19, height: 1.9),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(poem.author.fullName,
                          style: t.titleSmall?.copyWith(
                              color: AppTheme.accentDeep,
                              fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
