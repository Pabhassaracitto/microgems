// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'presentation/screens/home/dashboard_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MicroGemsApp(),
    ),
  );
}

class MicroGemsApp extends StatelessWidget {
  const MicroGemsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MicroGems',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'NotoSans',
        useMaterial3: true,
        primaryColor: const Color(0xFF5B4A3F),
      ),
      home: const DashboardScreen(),
    );
  }
}
