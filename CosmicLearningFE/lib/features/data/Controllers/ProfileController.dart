import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../Presentation/Providers/profileProviders/profileProvider.dart';

class ProfileController extends StateNotifier<AsyncValue<void>> {
  final Ref ref;

  ProfileController(this.ref) : super(const AsyncData(null));

  Future<bool> updatePassword(String password) async {
    state = const AsyncLoading();
    final success = await ref
        .read(profileRepositoryProvider)
        .getUpdatePasswordStatus(password);
    state = const AsyncData(null);
    return success;
  }

  Future<bool> updateProfile(String name, String email) async {
    state = const AsyncLoading();
    final success = await ref
        .read(profileRepositoryProvider)
        .getUpdateDataStatus(name, email);
    if (success) {
      ref.invalidate(futureProfileProvider);
    }
    state = const AsyncData(null);
    return success;
  }
}
