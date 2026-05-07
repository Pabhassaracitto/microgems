// lib/presentation/screens/session/bit_card_widget.dart

import 'package:flutter/material.dart';
import '../../../data/models/bit_model.dart';
import '../../../data/models/intelligence_unit.dart';

class BitCardWidget extends StatelessWidget {
  final BitModel bit;
  final bool showParentView;
  final int currentIpLevel;

  const BitCardWidget({
    super.key,
    required this.bit,
    this.showParentView = false,
    required this.currentIpLevel,
  });

  @override
  Widget build(BuildContext context) {
    return showParentView
        ? _buildParentView(context)
        : _buildChildView(context);
  }

  Widget _buildChildView(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Image.network(
                bit.imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stack) =>
                    const Icon(Icons.image, size: 100),
              ),
            ),
          ),
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Text(
              bit.nameVi,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParentView(BuildContext context) {
    final ipUnit = bit.intelligencePrograms.firstWhere(
      (u) => u.level == currentIpLevel,
      orElse: () => bit.intelligencePrograms.first,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EF),
      appBar: AppBar(
        title: Text('${bit.nameVi} - Level $currentIpLevel'),
        backgroundColor: const Color(0xFF5B4A3F),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF5B4A3F),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Intelligence Program',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              ipUnit.factVi,
              style: const TextStyle(
                  fontSize: 22, height: 1.5, fontWeight: FontWeight.w500),
            ),
            if (ipUnit.factPali != null) ...[
              const SizedBox(height: 16),
              Text(
                ipUnit.factPali!,
                style: const TextStyle(
                    fontSize: 18,
                    color: Colors.brown,
                    fontStyle: FontStyle.italic),
              ),
            ],
            const Divider(height: 48),
            _buildCitationPanel(ipUnit),
          ],
        ),
      ),
    );
  }

  Widget _buildCitationPanel(IntelligenceUnit unit) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(unit.citation,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.grey)),
              _buildQAStatusBadge(unit.qaStatus),
            ],
          ),
          const SizedBox(height: 8),
          Text(unit.citationFull,
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildQAStatusBadge(QAStatus status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: status == QAStatus.approved
            ? Colors.green.withOpacity(0.1)
            : Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: status == QAStatus.approved ? Colors.green : Colors.blue,
        ),
      ),
    );
  }
}
