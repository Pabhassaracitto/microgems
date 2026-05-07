import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/datasources/local/hive_init.dart';
import '../../data/models/bit_hive_model.dart';

// Active profile
final activeProfileProvider = Provider<ChildProfileHive?>((ref) {
  return ref.watch(profileNotifierProvider).activeProfile;
});

// All profiles
final allProfilesProvider =
    FutureProvider<List<ChildProfileHive>>((ref) async {
  return HiveInit.profiles.values.toList();
});

// Profile state
class ProfileState {
  final ChildProfileHive? activeProfile;
  final List<ChildProfileHive> allProfiles;

  const ProfileState({
    this.activeProfile,
    this.allProfiles = const [],
  });
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier() : super(const ProfileState()) {
    _load();
  }

  Future<void> _load() async {
    final profiles = HiveInit.profiles.values.toList();
    final active = profiles.isNotEmpty ? profiles.first : null;
    state = ProfileState(
      activeProfile: active,
      allProfiles: profiles,
    );
  }

  Future<void> createProfile({required String name}) async {
    final profile = ChildProfileHive(
      id: const Uuid().v4(),
      name: name,
      createdAt: DateTime.now(),
    );
    await HiveInit.profiles.put(profile.id, profile);
    await _load();
  }

  Future<void> setActiveProfile(String id) async {
    final profile = HiveInit.profiles.get(id);
    state = ProfileState(
      activeProfile: profile,
      allProfiles: state.allProfiles,
    );
  }

  Future<void> addCategory({
    required String profileId,
    required String categoryId,
  }) async {
    final profile = HiveInit.profiles.get(profileId);
    if (profile == null) return;
    if (profile.activeCategories.contains(categoryId)) return;
    if (!profile.canAddCategory) return;

    profile.activeCategories.add(categoryId);
    await profile.save();
    await _load();
  }

  Future<void> removeCategory({
    required String profileId,
    required String categoryId,
  }) async {
    final profile = HiveInit.profiles.get(profileId);
    if (profile == null) return;

    profile.activeCategories.remove(categoryId);
    await profile.save();
    await _load();
  }

  Future<void> updateSpeed({
    required String profileId,
    required int speedMs,
  }) async {
    final profile = HiveInit.profiles.get(profileId);
    if (profile == null) return;

    profile.displaySpeedMs = speedMs.clamp(500, 2000);
    await profile.save();
    await _load();
  }
}

final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier();
});
