import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/datasources/local/hive_init.dart';
import '../../data/models/bit_hive_model.dart';

// Profile state
//
// Lưu ý: ChildProfileHive là HiveObject được sửa tại chỗ (mutable) — cùng một
// instance trước và sau khi thêm mục học. Vì vậy UI phải watch
// [profileNotifierProvider] (mỗi lần cập nhật tạo ProfileState mới với
// [revision] tăng dần) thay vì so sánh instance profile.
class ProfileState {
  final String? activeProfileId;
  final List<ChildProfileHive> allProfiles;
  final int revision;

  const ProfileState({
    this.activeProfileId,
    this.allProfiles = const [],
    this.revision = 0,
  });

  ChildProfileHive? get activeProfile {
    if (allProfiles.isEmpty) return null;
    for (final p in allProfiles) {
      if (p.id == activeProfileId) return p;
    }
    return allProfiles.first;
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier() : super(const ProfileState()) {
    _load();
  }

  /// Tải lại danh sách hồ sơ, giữ nguyên hồ sơ đang chọn (nếu còn tồn tại).
  void _load({String? activeId}) {
    final profiles = HiveInit.profiles.values.toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final wanted = activeId ?? state.activeProfileId;
    final resolvedId = profiles.any((p) => p.id == wanted)
        ? wanted
        : (profiles.isNotEmpty ? profiles.first.id : null);

    state = ProfileState(
      activeProfileId: resolvedId,
      allProfiles: profiles,
      revision: state.revision + 1,
    );
  }

  /// Tạo hồ sơ mới và chọn luôn hồ sơ đó làm hồ sơ đang học.
  Future<ChildProfileHive> createProfile({required String name}) async {
    final profile = ChildProfileHive(
      id: const Uuid().v4(),
      name: name,
      createdAt: DateTime.now(),
    );
    await HiveInit.profiles.put(profile.id, profile);
    _load(activeId: profile.id);
    return profile;
  }

  Future<void> setActiveProfile(String id) async {
    _load(activeId: id);
  }

  Future<void> addCategory({
    required String profileId,
    required String categoryId,
  }) async {
    final profile = HiveInit.profiles.get(profileId);
    if (profile == null) return;
    if (profile.activeCategories.contains(categoryId)) return;
    if (!profile.canAddCategory) return;

    // Tạo list mới (tránh lỗi list cố định/const khi đọc từ Hive)
    profile.activeCategories = [...profile.activeCategories, categoryId];
    await profile.save();
    _load();
  }

  Future<void> removeCategory({
    required String profileId,
    required String categoryId,
  }) async {
    final profile = HiveInit.profiles.get(profileId);
    if (profile == null) return;

    profile.activeCategories =
        profile.activeCategories.where((c) => c != categoryId).toList();
    await profile.save();
    _load();
  }

  Future<void> updateSpeed({
    required String profileId,
    required int speedMs,
  }) async {
    final profile = HiveInit.profiles.get(profileId);
    if (profile == null) return;

    profile.displaySpeedMs = speedMs.clamp(500, 2000);
    await profile.save();
    _load();
  }
}

final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier();
});

// Active profile — tiện dụng cho nơi chỉ cần đọc 1 lần (ref.read).
// UI cần rebuild khi profile thay đổi nên watch profileNotifierProvider.
final activeProfileProvider = Provider<ChildProfileHive?>((ref) {
  return ref.watch(profileNotifierProvider).activeProfile;
});

// All profiles — luôn đồng bộ với ProfileNotifier (không cache cũ).
final allProfilesProvider = Provider<List<ChildProfileHive>>((ref) {
  return ref.watch(profileNotifierProvider).allProfiles;
});
