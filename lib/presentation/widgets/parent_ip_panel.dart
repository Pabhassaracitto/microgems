import 'package:flutter/material.dart';
import '../../domain/entities/bit_entity.dart';

class ParentIPPanel extends StatelessWidget {
  final BitEntity bit;

  const ParentIPPanel({super.key, required this.bit});

  @override
  Widget build(BuildContext context) {
    final ip = bit.getLevel(1); // Default level 1
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        border: Border(top: BorderSide(color: Colors.blue.withOpacity(0.2))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('THÔNG TIN CHO CHA MẸ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          const SizedBox(height: 4),
          Text(ip?.factVi ?? 'Chưa có dữ liệu', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 2),
          Text('Nguồn: ${ip?.citation ?? "N/A"}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}
