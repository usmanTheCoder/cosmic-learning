import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../data/Controllers/SettingsController.dart';
import '../../../data/Repositories/settingsRepo/SettingsRepository.dart';
import '../../../data/Services/settingsService/SettingsService.dart';


final baseUrlProvider = Provider<String>((ref) => "http://10.0.2.2:8080");

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final baseUrl = ref.watch(baseUrlProvider);
  return SettingsRepository(baseUrl: baseUrl);
});

final settingsServiceProvider = Provider<SettingsService>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return SettingsService(repo);
});

final settingsControllerProvider = StateNotifierProvider.family<SettingsController, SettingsState, int>((ref, userId) {
  final service = ref.watch(settingsServiceProvider);
  return SettingsController(service: service, userId: userId);
});