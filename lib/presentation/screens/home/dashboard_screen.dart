// lib/presentation/screens/home/dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/session_provider.dart';
import '../session/session_screen.dart';
import '../../../data/models/bit_model.dart';
import '../../../data/models/intelligence_unit.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);

    if (session != null) {
      return const SessionScreen();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF9),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                const SizedBox(height: 32),
                _buildStartCard(ref),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 80, bottom: 40, left: 24, right: 24),
      decoration: const BoxDecoration(
        color: Color(0xFF5B4A3F),
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('MicroGems',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Bản đồ Tam Tạng cho trẻ em',
              style: TextStyle(color: Colors.white70, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildStartCard(WidgetRef ref) {
    return GestureDetector(
      onTap: () => _startDemoSession(ref),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bắt đầu buổi học',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('38 Điềm lành • 800ms / Thẻ',
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                  color: Colors.green, shape: BoxShape.circle),
              child:
                  const Icon(Icons.play_arrow, color: Colors.white, size: 32),
            ),
          ],
        ),
      ),
    );
  }

  void _startDemoSession(WidgetRef ref) {
    // Mock data for demo
    final mockBit = BitModel(
      bitType: BitType.sutta,
      pitaka: Pitaka.sutta,
      nikaya: 'khuddaka',
      collection: 'sutta_nipata',
      ref: 'Sn 2.4',
      nameVi: 'Kinh Điềm Lành',
      namePali: 'Maṅgala Sutta',
      imagePath:
          'https://images.unsplash.com/photo-1542385151-efd9000785a0?q=80&w=1000',
      audioViPath: '',
      audioPaliPath: '',
      qaStatus: QAStatus.approved,
      intelligencePrograms: [
        const IntelligenceUnit(
          level: 1,
          factVi: 'Maṅgala Sutta trình bày 38 điềm lành',
          citation: 'Sn 2.4',
          citationFull: 'Andersen & Smith, PTS 1913',
          qaStatus: QAStatus.approved,
        ),
      ],
    );

    ref.read(sessionProvider.notifier).startSession(
      bits: [mockBit, mockBit, mockBit],
      childId: 'child_1',
    );
  }
}
