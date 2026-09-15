import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart';
import '../../Presentation/Providers/profileProviders/profileProvider.dart';

class ProfileController extends StateNotifier<AsyncValue<void>> {
  final Ref ref;

  ProfileController(this.ref) : super( AsyncData(null));

  Future<bool> updatePassword(String password) async {
    state = const AsyncLoading();

    final response = await ref
        .read(profileRepositoryProvider)
        .getUpdatePasswordStatus(password);

   state = const AsyncData(null);

    return response.statusCode == 200;
  }

  Future<bool> updateProfile(String name, String email) async {
    state = const AsyncLoading();

    final response = await ref
        .read(profileRepositoryProvider)
        .getUpdateDataStatus(name, email);

    if (response.statusCode == 200) {
      ref.invalidate(futureProfileProvider);
    }

    state = const AsyncData(null);

    return response.statusCode == 200;
  }

  Future<bool> uploadPhoto() async {
    state = const AsyncLoading();

    final response =
    await ref.read(profileRepositoryProvider).getImageUploadResponse();

    state = const AsyncData(null);

    if (response == null) return false;

    if (response.statusCode == 200) {
      ref.invalidate(futureProfileProvider);
      return true;
    }

    return false;
  }
}

