class AppConstants {
  // App Info
  static const String appName = 'محلك - Smart Shop Keeper';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // API Configuration
  static const int apiTimeoutSeconds = 30;
  static const int connectionTimeoutSeconds = 30;
  static const int receiveTimeoutSeconds = 30;
  
  // Local Storage Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyUserRole = 'user_role';
  static const String keyBranchId = 'branch_id';
  static const String keyLanguage = 'language';
  static const String keyThemeMode = 'theme_mode';
  static const String keyBiometricEnabled = 'biometric_enabled';
  static const String keyOnboardingCompleted = 'onboarding_completed';
  static const String keyLastSyncTime = 'last_sync_time';
  static const String keyOfflineMode = 'offline_mode';
  
  // Validation Constants
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int phoneNumberLength = 9;
  static const String phoneNumberPrefix = '7'; // للأرقام اليمنية
  static const int otpLength = 6;
  static const int otpResendDelaySeconds = 60;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Image Upload
  static const int maxImageSizeMB = 5;
  static const List<String> allowedImageFormats = ['jpg', 'jpeg', 'png'];
  
  // Cache Configuration
  static const Duration cacheExpiry = Duration(hours: 1);
  static const Duration longCacheExpiry = Duration(days: 7);
  
  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  static const double iconSize = 24.0;
  static const double largeIconSize = 32.0;
  static const double smallIconSize = 16.0;
  
  // Business Logic Constants (اليمن)
  static const double defaultTaxRate = 0.05; // 5% ضريبة مبيعات في اليمن
  static const double maxDiscountPercent = 50.0;
  static const int maxCreditDays = 30;
  static const int stockAlertThreshold = 5;
  static const int lowStockThreshold = 10;
  
  // Loyalty Points (بالريال اليمني)
  static const double pointsPerYER = 1.0;
  static const double yerPerPoint = 1.0;
  static const int minPointsToRedeem = 1000; // 1000 ريال يمني
  
  // Barcode Types
  static const List<String> supportedBarcodeTypes = [
    'UPC_A',
    'UPC_E', 
    'EAN_13',
    'EAN_8',
    'CODE_128',
    'CODE_39',
    'CODE_93',
    'CODABAR',
    'ITF',
    'QR_CODE',
    'DATA_MATRIX',
    'PDF_417'
  ];
  
  // File Paths
  static const String backupFolderName = 'SmartShopKeeperBackups';
  static const String exportFolderName = 'SmartShopKeeperExports';
  static const String logsFolderName = 'SmartShopKeeperLogs';
  
  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiDateTimeFormat = 'yyyy-MM-ddTHH:mm:ss.SSSZ';
  
  // Currency (العملة اليمنية)
  static const String defaultCurrency = 'YER';
  static const String currencySymbol = 'ر.ي';
  static const String currencyName = 'ريال يمني';
  static const int currencyDecimals = 0; // الريال اليمني لا يوجد به عشري
  
  // Yemen Specific Information (معلومات خاصة باليمن)
  static const String countryCode = 'YE';
  static const String countryName = 'اليمن';
  static const String timeZone = 'Asia/Aden';
  static const String phoneCountryCode = '+967';
  static const List<String> yemeniPhonePrefixes = [
    '70', '71', '73', '77', '78', // MTN Yemen
    '73', '77', // Sabafon
    '71', '78', // Y Telecom
    '01', '02', '03', '04', '05', '06', '07', // هواتف أرضية
  ];
  
  // Yemeni Governorates (المحافظات اليمنية)
  static const List<String> yemeniGovernorates = [
    'صنعاء', 'عدن', 'تعز', 'الحديدة', 'إب', 'أبين',
    'البيضاء', 'الجوف', 'الضالع', 'المحويت',
    'المهرة', 'حجة', 'حضرموت', 'دهالك',
    'ريمة', 'شبوة', 'صعدة', 'لحج', 'مأرب', 'سقطرى'
  ];
  
  // Default Yemen Admin User (مستخدم أدمن افتراضي)
  static const String defaultAdminPhone = '777123456';
  static const String defaultAdminPassword = 'Admin@123';
  static const String defaultAdminName = 'مدير النظام';
  
  // Background Tasks
  static const String syncTaskName = 'sync_data_task';
  static const String backupTaskName = 'backup_data_task';
  static const Duration syncInterval = Duration(minutes: 15);
  static const Duration backupInterval = Duration(hours: 24);
  
  // Network
  static const String userAgent = 'SmartShopKeeper/1.0.0 (Android/iOS)';
  
  // Error Messages Keys
  static const String errorGeneral = 'something_went_wrong';
  static const String errorNetwork = 'connection_error';
  static const String errorServer = 'server_error';
  static const String errorTimeout = 'request_timeout';
  static const String errorUnauthorized = 'unauthorized_access';
  static const String errorNotFound = 'resource_not_found';
  static const String errorValidation = 'validation_error';
  
  // Success Messages Keys
  static const String successGeneral = 'operation_successful';
  static const String successSave = 'data_saved_successfully';
  static const String successDelete = 'data_deleted_successfully';
  static const String successSync = 'data_synced_successfully';
}
