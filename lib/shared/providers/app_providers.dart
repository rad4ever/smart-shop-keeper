import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/constants/app_constants.dart';
import '../../core/network/api_client.dart';

// مزود التخزين الآمن
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accountName: AppConstants.appName,
    ),
  );
});

// مزود عميل API
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

// مزود وضع السمة (فاتح/مظلم)
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final FlutterSecureStorage _storage;

  ThemeModeNotifier(this._storage) : super(ThemeMode.system) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final themeMode = await _storage.read(key: AppConstants.keyThemeMode);
    if (themeMode != null) {
      switch (themeMode) {
        case 'light':
          state = ThemeMode.light;
          break;
        case 'dark':
          state = ThemeMode.dark;
          break;
        default:
          state = ThemeMode.system;
      }
    }
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = themeMode;
    String themeModeString;
    switch (themeMode) {
      case ThemeMode.light:
        themeModeString = 'light';
        break;
      case ThemeMode.dark:
        themeModeString = 'dark';
        break;
      default:
        themeModeString = 'system';
    }
    await _storage.write(key: AppConstants.keyThemeMode, value: themeModeString);
  }

  void toggleTheme() {
    switch (state) {
      case ThemeMode.light:
        setThemeMode(ThemeMode.dark);
        break;
      case ThemeMode.dark:
        setThemeMode(ThemeMode.system);
        break;
      default:
        setThemeMode(ThemeMode.light);
    }
  }
}

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return ThemeModeNotifier(storage);
});

// مزود اللغة
class LocaleNotifier extends StateNotifier<Locale> {
  final FlutterSecureStorage _storage;

  LocaleNotifier(this._storage) : super(const Locale('ar', 'SA')) {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final languageCode = await _storage.read(key: AppConstants.keyLanguage);
    if (languageCode != null) {
      switch (languageCode) {
        case 'ar':
          state = const Locale('ar', 'YE');
          break;
        case 'en':
          state = const Locale('en', 'US');
          break;
        default:
          state = const Locale('ar', 'YE');
      }
    }
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await _storage.write(key: AppConstants.keyLanguage, value: locale.languageCode);
  }

  Future<void> toggleLocale() async {
    final newLocale = state.languageCode == 'ar' 
        ? const Locale('en', 'US') 
        : const Locale('ar', 'SA');
    await setLocale(newLocale);
  }

  bool get isArabic => state.languageCode == 'ar';
  bool get isEnglish => state.languageCode == 'en';
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return LocaleNotifier(storage);
});

// مزود حالة الاتصال
enum ConnectionStatus { connected, disconnected, unknown }

class ConnectivityNotifier extends StateNotifier<ConnectionStatus> {
  ConnectivityNotifier() : super(ConnectionStatus.unknown);

  void updateConnectionStatus(ConnectionStatus status) {
    state = status;
  }
}

final connectivityProvider = StateNotifierProvider<ConnectivityNotifier, ConnectionStatus>((ref) {
  return ConnectivityNotifier();
});

// مزود المستخدم الحالي
class CurrentUserNotifier extends StateNotifier<Map<String, dynamic>?> {
  final FlutterSecureStorage _storage;

  CurrentUserNotifier(this._storage) : super(null) {
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final userId = await _storage.read(key: AppConstants.keyUserId);
    final userRole = await _storage.read(key: AppConstants.keyUserRole);
    final branchId = await _storage.read(key: AppConstants.keyBranchId);

    if (userId != null) {
      state = {
        'userId': userId,
        'userRole': userRole,
        'branchId': branchId,
      };
    }
  }

  Future<void> setCurrentUser({
    required String userId,
    required String userRole,
    String? branchId,
  }) async {
    state = {
      'userId': userId,
      'userRole': userRole,
      'branchId': branchId,
    };

    await _storage.write(key: AppConstants.keyUserId, value: userId);
    await _storage.write(key: AppConstants.keyUserRole, value: userRole);
    if (branchId != null) {
      await _storage.write(key: AppConstants.keyBranchId, value: branchId);
    }
  }

  Future<void> clearCurrentUser() async {
    state = null;
    await _storage.delete(key: AppConstants.keyUserId);
    await _storage.delete(key: AppConstants.keyUserRole);
    await _storage.delete(key: AppConstants.keyBranchId);
    await _storage.delete(key: AppConstants.keyAuthToken);
    await _storage.delete(key: AppConstants.keyRefreshToken);
  }

  bool get isLoggedIn => state != null;
  String? get userId => state?['userId'];
  String? get userRole => state?['userRole'];
  String? get branchId => state?['branchId'];

  bool get isOwner => userRole == 'owner';
  bool get isManager => userRole == 'manager' || isOwner;
  bool get isCashier => userRole == 'cashier' || isManager;
  bool get isAccountant => userRole == 'accountant' || isManager;
  bool get isInventoryManager => userRole == 'inventory' || isManager;
}

final currentUserProvider = StateNotifierProvider<CurrentUserNotifier, Map<String, dynamic>?>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return CurrentUserNotifier(storage);
});

// مزود إعدادات التطبيق
class AppSettingsNotifier extends StateNotifier<Map<String, dynamic>> {
  final FlutterSecureStorage _storage;

  AppSettingsNotifier(this._storage) : super({
    'biometricEnabled': false,
    'onboardingCompleted': false,
    'offlineMode': false,
    'lastSyncTime': null,
  }) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final biometricEnabled = await _storage.read(key: AppConstants.keyBiometricEnabled);
    final onboardingCompleted = await _storage.read(key: AppConstants.keyOnboardingCompleted);
    final offlineMode = await _storage.read(key: AppConstants.keyOfflineMode);
    final lastSyncTime = await _storage.read(key: AppConstants.keyLastSyncTime);

    state = {
      'biometricEnabled': biometricEnabled == 'true',
      'onboardingCompleted': onboardingCompleted == 'true',
      'offlineMode': offlineMode == 'true',
      'lastSyncTime': lastSyncTime,
    };
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    state = {...state, 'biometricEnabled': enabled};
    await _storage.write(key: AppConstants.keyBiometricEnabled, value: enabled.toString());
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    state = {...state, 'onboardingCompleted': completed};
    await _storage.write(key: AppConstants.keyOnboardingCompleted, value: completed.toString());
  }

  Future<void> setOfflineMode(bool offline) async {
    state = {...state, 'offlineMode': offline};
    await _storage.write(key: AppConstants.keyOfflineMode, value: offline.toString());
  }

  Future<void> setLastSyncTime(DateTime? syncTime) async {
    final syncTimeString = syncTime?.toIso8601String();
    state = {...state, 'lastSyncTime': syncTimeString};
    if (syncTimeString != null) {
      await _storage.write(key: AppConstants.keyLastSyncTime, value: syncTimeString);
    } else {
      await _storage.delete(key: AppConstants.keyLastSyncTime);
    }
  }

  bool get biometricEnabled => state['biometricEnabled'] ?? false;
  bool get onboardingCompleted => state['onboardingCompleted'] ?? false;
  bool get offlineMode => state['offlineMode'] ?? false;
  DateTime? get lastSyncTime {
    final timeString = state['lastSyncTime'] as String?;
    return timeString != null ? DateTime.tryParse(timeString) : null;
  }
}

final appSettingsProvider = StateNotifierProvider<AppSettingsNotifier, Map<String, dynamic>>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return AppSettingsNotifier(storage);
});

// مزود حالة التحميل العامة
class GlobalLoadingNotifier extends StateNotifier<bool> {
  GlobalLoadingNotifier() : super(false);

  void setLoading(bool loading) {
    state = loading;
  }

  void startLoading() => setLoading(true);
  void stopLoading() => setLoading(false);
}

final globalLoadingProvider = StateNotifierProvider<GlobalLoadingNotifier, bool>((ref) {
  return GlobalLoadingNotifier();
});

// مزود الرسائل العامة
class GlobalMessageNotifier extends StateNotifier<String?> {
  GlobalMessageNotifier() : super(null);

  void showMessage(String message) {
    state = message;
    // مسح الرسالة تلقائياً بعد 3 ثوانٍ
    Future.delayed(const Duration(seconds: 3), () {
      state = null;
    });
  }

  void clearMessage() {
    state = null;
  }
}

final globalMessageProvider = StateNotifierProvider<GlobalMessageNotifier, String?>((ref) {
  return GlobalMessageNotifier();
});

// دالة مساعدة للحصول على جميع الموفرون في مكان واحد
class AppProviders {
  static List<Override> getOverrides() {
    return [
      // يمكن إضافة overrides هنا للاختبار
    ];
  }
}
