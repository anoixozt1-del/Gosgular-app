import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'root_page.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const GoshgularApp());
}

class GoshgularApp extends StatelessWidget {
  const GoshgularApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Goşgular',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const RootPage(),
    );
  }
}
