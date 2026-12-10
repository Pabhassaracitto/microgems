import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/datasources/local/hive_init.dart';
import '../../../data/models/bit_hive_model.dart';
import '../../../services/po_confirmation_service.dart';
import 'review_row.dart';

/// Bảng duyệt cho PO — Plan 1.4b, lane `APP-001-REVIEW-PANEL`.
///
/// Chỉ tồn tại trong **bản xem trước**: màn này tự chặn khi [enabled] = false
/// (AppBar Dashboard cũng không hiện lối vào — xem `dashboard_screen.dart`), và
/// màn cũng không nhận điều hướng nào từ bản release.
///
/// Cờ được tiêm qua tham số để test được cả hai trạng thái; Dashboard truyền
/// `QAGateService.contentPreview` vào — bản thân widget không đọc hằng đó.
class ReviewerPanelScreen extends ConsumerStatefulWidget {
  /// `false` → không dựng nội dung nào (bản release).
  final bool enabled;

  /// Nguồn dòng duyệt. `null` → đọc các Bit đã seed trong Hive.
  final List<ReviewRow>? rowsOverride;

  /// Nguồn xác nhận. `null` → dùng store của app (Hive box `po_confirmations`).
  final PoConfirmationStore? storeOverride;

  /// Ngày in trong tiêu đề văn bản sao chép (test cần cố định).
  final DateTime? today;

  const ReviewerPanelScreen({
    super.key,
    required this.enabled,
    this.rowsOverride,
    this.storeOverride,
    this.today,
  });

  @override
  ConsumerState<ReviewerPanelScreen> createState() =>
      _ReviewerPanelScreenState();
}

class _ReviewerPanelScreenState extends ConsumerState<ReviewerPanelScreen> {
  ReviewFilter _filter = ReviewFilter.none;
  final TextEditingController _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  PoConfirmationStore? _storeCache;

  /// Đọc store một lần cho mỗi lần mở màn — tránh tạo store mới sau mỗi rebuild.
  PoConfirmationStore get _store {
    final cached = _storeCache;
    if (cached != null) return cached;
    final created = widget.storeOverride ??
        ref.read<PoConfirmationStore>(poConfirmationStoreProvider);
    _storeCache = created;
    return created;
  }

  List<ReviewRow> _loadRows() {
    if (widget.rowsOverride != null) return widget.rowsOverride!;
    final bits = Hive.isBoxOpen(HiveInit.bitsBox)
        ? HiveInit.bits.values.toList()
        : <BitHiveModel>[];
    return ReviewRow.fromBits(bits);
  }

  Future<void> _toggle(ReviewRow row, bool value) async {
    await _store.setConfirmed(row.key, value);
    if (mounted) setState(() {});
  }

  Future<void> _copyList(List<ReviewRow> rows) async {
    final confirmed = _store.confirmedKeys.where((key) {
      // Chỉ sao chép dòng peer_reviewed còn tồn tại trong gói nội dung hiện tại.
      return rows.any((r) => r.key == key && r.canConfirm);
    });
    final text = buildConfirmationText(
      confirmed,
      date: widget.today ?? DateTime.now(),
    );
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          confirmed.isEmpty
              ? 'Chưa có dòng nào được xác nhận — đã chép tiêu đề trống.'
              : 'Đã chép ${confirmed.length} dòng. Dán vào tệp rồi chạy '
                  '`python3 tool/hoi_dong.py po <tệp>`.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // D26: bản release không có màn này. Dòng dưới là chốt chặn cuối cùng.
    if (!widget.enabled) {
      return const Scaffold(
        body: Center(child: Text('Bảng duyệt chỉ có ở bản xem trước.')),
      );
    }

    final all = _loadRows();
    final counts = countByStatus(all);
    final visible = _filter.apply(all);
    final categories = all.map((r) => r.categoryId).toSet().toList()..sort();

    return Scaffold(
      backgroundColor: AppTheme.backgroundWarm,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        title: const Text('Bảng duyệt'),
        actions: [
          IconButton(
            key: const Key('reviewer-copy'),
            tooltip: 'Sao chép danh sách xác nhận',
            icon: const Icon(Icons.copy_all),
            onPressed: () => _copyList(all),
          ),
        ],
      ),
      body: Column(
        children: [
          _StatusCounts(counts: counts, total: all.length),
          _FilterBar(
            filter: _filter,
            categories: categories,
            controller: _search,
            onChanged: (f) => setState(() => _filter = f),
          ),
          const Divider(height: 1),
          Expanded(
            child: visible.isEmpty
                ? const Center(child: Text('Không có dòng nào khớp bộ lọc.'))
                : ListView.separated(
                    key: const Key('reviewer-list'),
                    itemCount: visible.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final row = visible[i];
                      return _ReviewRowTile(
                        row: row,
                        confirmed: _store.isConfirmed(row.key),
                        onToggle: row.canConfirm
                            ? (v) => _toggle(row, v)
                            : null,
                      );
                    },
                  ),
          ),
          _CopyFooter(
            confirmedCount: _store.confirmedKeys
                .where((k) => all.any((r) => r.key == k && r.canConfirm))
                .length,
            onCopy: () => _copyList(all),
          ),
        ],
      ),
    );
  }
}

// ─── Số đếm theo trạng thái ───────────────────────────────

class _StatusCounts extends StatelessWidget {
  final Map<QAStatus, int> counts;
  final int total;

  const _StatusCounts({required this.counts, required this.total});

  int get confirmable => counts[QAStatus.peerReviewed] ?? 0;

  @override
  Widget build(BuildContext context) {
    // Ví dụ: "approved 0 · peer_reviewed 12 · self_checked 142"
    final text = kQaStatusOrder
        .map((s) => '${statusLabelFor(s)} ${counts[s] ?? 0}')
        .join(' · ');
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            key: const Key('reviewer-counts'),
            text,
            style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
          ),
          const SizedBox(height: 4),
          Text(
            key: const Key('reviewer-total'),
            '$total dòng · $confirmable dòng peer_reviewed chờ PO xác nhận',
            style: const TextStyle(fontSize: 11, color: AppTheme.textSub),
          ),
        ],
      ),
    );
  }
}

// ─── Bộ lọc ───────────────────────────────────────────────

class _FilterBar extends StatelessWidget {
  final ReviewFilter filter;
  final List<String> categories;
  final TextEditingController controller;
  final ValueChanged<ReviewFilter> onChanged;

  const _FilterBar({
    required this.filter,
    required this.categories,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        children: [
          TextField(
            key: const Key('reviewer-search'),
            controller: controller,
            decoration: const InputDecoration(
              isDense: true,
              prefixIcon: Icon(Icons.search, size: 20),
              hintText: 'Tìm theo bit_id hoặc tên…',
            ),
            onChanged: (q) => onChanged(filter.copyWith(query: q)),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  key: const Key('reviewer-chip-status-all'),
                  label: const Text('Tất cả trạng thái'),
                  selected: filter.status == null,
                  onSelected: (_) => onChanged(filter.copyWith(clearStatus: true)),
                ),
                for (final status in kQaStatusOrder) ...[
                  const SizedBox(width: 6),
                  FilterChip(
                    key: Key('reviewer-chip-status-${statusLabelFor(status)}'),
                    label: Text(statusLabelFor(status)),
                    selected: filter.status == status,
                    onSelected: (on) => onChanged(
                      on
                          ? filter.copyWith(status: status)
                          : filter.copyWith(clearStatus: true),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  key: const Key('reviewer-chip-category-all'),
                  label: const Text('Mọi nhóm'),
                  selected: filter.categoryId == null,
                  onSelected: (_) =>
                      onChanged(filter.copyWith(clearCategory: true)),
                ),
                for (final id in categories) ...[
                  const SizedBox(width: 6),
                  FilterChip(
                    key: Key('reviewer-chip-category-$id'),
                    label: Text(categoryLabel(id)),
                    selected: filter.categoryId == id,
                    onSelected: (on) => onChanged(
                      on
                          ? filter.copyWith(categoryId: id)
                          : filter.copyWith(clearCategory: true),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Một dòng ─────────────────────────────────────────────

class _ReviewRowTile extends StatelessWidget {
  final ReviewRow row;
  final bool confirmed;
  final ValueChanged<bool>? onToggle;

  const _ReviewRowTile({
    required this.row,
    required this.confirmed,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  key: Key('reviewer-row-${row.key}'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _showDetail(context, row),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${row.bitId}#${row.level}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: AppTheme.textMain,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        row.nameVi,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textMain,
                        ),
                      ),
                      Text(
                        row.namePali,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSub,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${categoryLabel(row.categoryId)} · '
                        'reviewed_by: ${row.reviewedBy ?? '—'}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.textSub,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              StatusChip(status: row.status),
              if (row.canConfirm)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      key: Key('reviewer-confirm-${row.key}'),
                      value: confirmed,
                      activeColor: AppTheme.primary,
                      onChanged: (v) => onToggle?.call(v ?? false),
                    ),
                    const Text(
                      'PO xác nhận',
                      style: TextStyle(fontSize: 10, color: AppTheme.textSub),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Chip màu theo `qa_status`.
class StatusChip extends StatelessWidget {
  final QAStatus status;

  const StatusChip({super.key, required this.status});

  static Color colorFor(QAStatus status) => switch (status) {
        QAStatus.approved => const Color(0xFF2E7D32),
        QAStatus.peerReviewed => const Color(0xFF1565C0),
        QAStatus.selfChecked => const Color(0xFF6A1B9A),
        QAStatus.disputed => const Color(0xFFC62828),
        QAStatus.draft => const Color(0xFF616161),
      };

  @override
  Widget build(BuildContext context) {
    final color = colorFor(status);
    return Container(
      key: Key('reviewer-status-${statusLabelFor(status)}'),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        statusLabelFor(status),
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}

// ─── Chi tiết một dòng ────────────────────────────────────

void _showDetail(BuildContext context, ReviewRow row) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '${row.bitId}#${row.level}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusChip(status: row.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(row.nameVi, style: const TextStyle(fontSize: 15)),
              Text(
                row.namePali,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSub,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16),
              _DetailBlock(label: 'Sự thật (Việt)', body: row.factVi),
              if ((row.factPali ?? '').isNotEmpty)
                _DetailBlock(label: 'Sự thật (Pali)', body: row.factPali!),
              _DetailBlock(
                label: 'Trích dẫn',
                body: '${row.citationFull}\n${row.citation}',
              ),
              // APP-002-CHU-GIAI-TOGGLE (D36 §3): người duyệt luôn thấy chú
              // giải — không phụ thuộc công tắc "Hiện chú giải" của người học.
              if (row.chuGiaiVi.isNotEmpty)
                _DetailBlock(
                  label: row.chuGiaiNguon.isEmpty
                      ? 'Chú giải'
                      : 'Chú giải · ${row.chuGiaiNguon}',
                  body: row.chuGiaiVi,
                ),
              if ((row.disputeNote ?? '').isNotEmpty)
                _DetailBlock(
                  label: 'Ghi chú tranh luận',
                  body: row.disputeNote!,
                ),
              const SizedBox(height: 8),
              Text(
                'reviewed_by: ${row.reviewedBy ?? '—'} · '
                'khoá: ${row.key}',
                style: const TextStyle(fontSize: 11, color: AppTheme.textSub),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _DetailBlock extends StatelessWidget {
  final String label;
  final String body;

  const _DetailBlock({required this.label, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSub,
            ),
          ),
          const SizedBox(height: 2),
          Text(body, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

// ─── Chân màn: nút sao chép ───────────────────────────────

class _CopyFooter extends StatelessWidget {
  final int confirmedCount;
  final VoidCallback onCopy;

  const _CopyFooter({required this.confirmedCount, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Đã xác nhận $confirmedCount dòng',
                style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
              ),
            ),
            ElevatedButton.icon(
              key: const Key('reviewer-copy-footer'),
              onPressed: onCopy,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.copy_all, size: 18),
              label: const Text('Sao chép danh sách xác nhận'),
            ),
          ],
        ),
      ),
    );
  }
}
