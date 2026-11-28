import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/Controllers/SettingsController.dart';
import '../../../data/Repositories/settingsRepo/SettingsRepository.dart';
import '../../../data/Services/settingsService/SettingsService.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository();
});

final settingsServiceProvider = Provider<SettingsService>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return SettingsService(repo);
});

final settingsControllerProvider =
    StateNotifierProvider.family<SettingsController, SettingsState, String>(
        (ref, userId) {
  final service = ref.watch(settingsServiceProvider);
  return SettingsController(service: service, userId: userId);
});
