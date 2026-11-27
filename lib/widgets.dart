import 'package:flutter/material.dart';

import 'data.dart';
import 'theme.dart';

class AuthorAvatar extends StatelessWidget {
  final Author author;
  final double radius;
  const AuthorAvatar({super.key, required this.author, this.radius = 32});

  @override
  Widget build(BuildContext context) {
    final fallback = CircleAvatar(
      radius: radius,
      backgroundColor: AppTheme.accent,
      child: Text(
        author.initials,
        style: TextStyle(
          fontSize: radius * 0.7,
          fontWeight: FontWeight.w800,
          color: AppTheme.ink,
        ),
      ),
    );
    final photo = author.photo;
    if (photo == null || photo.isEmpty) return fallback;
    return ClipOval(
      child: Image.asset(
        photo,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback,
      ),
    );
  }
}

const softGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppTheme.accent, Color(0xFFFFEBCB), Colors.white],
);

class SoftHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  const SoftHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
          24, MediaQuery.paddingOf(context).top + 28, 24, 28),
      decoration: const BoxDecoration(
        gradient: softGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(subtitle!, style: t.bodyLarge),
          ],
        ],
      ),
    );
  }
}
