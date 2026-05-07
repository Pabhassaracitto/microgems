// lib/presentation/widgets/bit_card_widget.dart

import 'package:flutter/material.dart';
import '../../domain/entities/bit_entity.dart';

class BitCardWidget extends StatelessWidget {
  final BitEntity bit;
  final bool isFastMode;

  const BitCardWidget({
    super.key,
    required this.bit,
    this.isFastMode = true,
  });

  @override
  Widget build(BuildContext context) {
    if (isFastMode) {
      return _buildChildView(context);
    } else {
      return _buildParentView(context);
    }
  }

  Widget _buildChildView(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // High Contrast Text — PRD AC-01
          Text(
            bit.nameVi,
            style: Theme.of(context).textTheme.displayLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          // Subtitle (Optional for child)
          Text(
            bit.namePali,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildParentView(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(bit.nameVi, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text(bit.namePali, style: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic)),
            const Divider(height: 32),
            const Text('Intelligence Programs:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...bit.intelligencePrograms.map((ip) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text('Level ${ip.level}: ${ip.factVi}'),
            )),
          ],
        ),
      ),
    );
  }
}
