import '../../Repositories/settingsRepo/SettingsRepository.dart';

class SettingsService {
  final SettingsRepository repository;

  SettingsService(this.repository);

  Future<bool> togglePush(String userId) => repository.togglePushNotifications(userId);

  Future<bool> toggleDND(String userId) => repository.toggleDoNotDisturb(userId);

  Future<bool> deleteUser(String userId) => repository.deleteAccount(userId);

  Future<Map<String, dynamic>?> fetchUser(String userId) => repository.getUser(userId);
}
