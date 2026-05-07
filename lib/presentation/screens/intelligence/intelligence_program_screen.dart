import 'package:flutter/material.dart';

class IntelligenceProgramScreen extends StatelessWidget {
  final String childId;
  final String categoryId;

  const IntelligenceProgramScreen({
    super.key,
    required this.childId,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chương trình Trí tuệ')),
      body: const Center(child: Text('Tính năng đang phát triển')),
    );
  }
}
