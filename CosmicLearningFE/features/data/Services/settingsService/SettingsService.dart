import '../../Repositories/settingsRepo/SettingsRepository.dart';

class SettingsService {
  final SettingsRepository repository;

  SettingsService(this.repository);

  Future<bool> togglePush(int userId) => repository.togglePushNotifications(userId);

  Future<bool> toggleDND(int userId) => repository.toggleDoNotDisturb(userId);

  Future<bool> deleteUser(int userId) => repository.deleteAccount(userId);

  Future<Map<String, dynamic>?> fetchUser(int userId) => repository.getUser(userId);
}