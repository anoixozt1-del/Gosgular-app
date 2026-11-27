import 'package:flutter/material.dart';

import 'theme.dart';
import 'widgets.dart';

class ProgrammerPage extends StatelessWidget {
  const ProgrammerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const SoftHeader(title: 'Programmist'),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 46,
                      backgroundColor: AppTheme.accent,
                      child: Icon(Icons.code_rounded,
                          size: 44, color: AppTheme.ink),
                    ),
                    const SizedBox(height: 16),
                    Text('Programmistiň ady Familiýasy',
                        textAlign: TextAlign.center,
                        style: t.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('Flutter programmist',
                        style: t.bodyMedium
                            ?.copyWith(color: AppTheme.accentDeep)),
                    const SizedBox(height: 16),
                    Text(
                      'Programmist barada maglumat şu ýerde ýazylar.',
                      textAlign: TextAlign.center,
                      style: t.bodyLarge?.copyWith(height: 1.6),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
