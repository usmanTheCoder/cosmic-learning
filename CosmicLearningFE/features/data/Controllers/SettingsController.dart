import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../Services/settingsService/SettingsService.dart';

class SettingsState {
  final bool pushNotifications;
  final bool doNotDisturb;
  final bool isLoading;

  SettingsState({
    required this.pushNotifications,
    required this.doNotDisturb,
    this.isLoading = false,
  });

  SettingsState copyWith({
    bool? pushNotifications,
    bool? doNotDisturb,
    bool? isLoading,
  }) {
    return SettingsState(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      doNotDisturb: doNotDisturb ?? this.doNotDisturb,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class SettingsController extends StateNotifier<SettingsState> {
  final SettingsService service;
  final int userId;

  SettingsController({required this.service, required this.userId})
      : super(SettingsState(pushNotifications: true, doNotDisturb: false)) {
    _loadUserSettings();
  }

  Future<void> _loadUserSettings() async {
    final data = await service.fetchUser(userId);
    if (data != null) {
      state = state.copyWith(
        pushNotifications: data['pushNotifications'] ?? true,
        doNotDisturb: data['doNotDisturb'] ?? false,
      );
    }
  }

  Future<void> togglePush() async {
    state = state.copyWith(isLoading: true);
    final success = await service.togglePush(userId);
    if (success) {
      state = state.copyWith(
        pushNotifications: !state.pushNotifications,
        isLoading: false,
      );
    } else {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> toggleDND() async {
    state = state.copyWith(isLoading: true);
    final success = await service.toggleDND(userId);
    if (success) {
      state = state.copyWith(
        doNotDisturb: !state.doNotDisturb,
        isLoading: false,
      );
    } else {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> deleteAccount() async {
    state = state.copyWith(isLoading: true);
    final success = await service.deleteUser(userId);
    state = state.copyWith(isLoading: false);

    return success;
  }
}