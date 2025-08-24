class RouteNames {
  // مسارات المصادقة
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String otpVerification = '/otp-verification';
  static const String forgotPassword = '/forgot-password';

  // المسارات الرئيسية
  static const String home = '/home';
  static const String dashboard = '/dashboard';

  // إدارة المخزون
  static const String inventory = '/inventory';
  static const String inventoryList = '/inventory/list';
  static const String productDetails = '/inventory/product/:productId';
  static const String addProduct = '/inventory/add';
  static const String editProduct = '/inventory/edit/:productId';
  static const String categories = '/inventory/categories';
  static const String addCategory = '/inventory/categories/add';
  static const String barcodeScanner = '/inventory/barcode-scanner';
  static const String stockAdjustment = '/inventory/stock-adjustment';

  // نقاط البيع (POS)
  static const String pos = '/pos';
  static const String cart = '/pos/cart';
  static const String checkout = '/pos/checkout';
  static const String receipt = '/pos/receipt/:saleId';
  static const String salesHistory = '/sales/history';
  static const String saleDetails = '/sales/:saleId';

  // إدارة العملاء
  static const String customers = '/customers';
  static const String customersList = '/customers/list';
  static const String customerDetails = '/customers/:customerId';
  static const String addCustomer = '/customers/add';
  static const String editCustomer = '/customers/edit/:customerId';
  static const String customerTransactions = '/customers/:customerId/transactions';
  static const String customerPayment = '/customers/:customerId/payment';
  static const String loyaltyPoints = '/customers/:customerId/loyalty';

  // التقارير والتحليلات
  static const String reports = '/reports';
  static const String salesReports = '/reports/sales';
  static const String inventoryReports = '/reports/inventory';
  static const String customerReports = '/reports/customers';
  static const String financialReports = '/reports/financial';
  static const String customReport = '/reports/custom';

  // الإعدادات
  static const String settings = '/settings';
  static const String profile = '/settings/profile';
  static const String appSettings = '/settings/app';
  static const String businessSettings = '/settings/business';
  static const String userManagement = '/settings/users';
  static const String addUser = '/settings/users/add';
  static const String editUser = '/settings/users/edit/:userId';
  static const String branches = '/settings/branches';
  static const String addBranch = '/settings/branches/add';
  static const String editBranch = '/settings/branches/edit/:branchId';
  static const String taxSettings = '/settings/tax';
  static const String paymentMethods = '/settings/payment-methods';
  static const String backupRestore = '/settings/backup-restore';
  static const String about = '/settings/about';
  static const String help = '/settings/help';

  // الإشعارات
  static const String notifications = '/notifications';
  static const String notificationDetails = '/notifications/:notificationId';

  // البحث
  static const String search = '/search';
  static const String searchResults = '/search/results';

  // الميزات المتقدمة
  static const String analytics = '/analytics';
  static const String aiInsights = '/ai-insights';
  static const String forecast = '/forecast';
  static const String recommendations = '/recommendations';

  // إدارة المخزون المتقدمة
  static const String stockAlerts = '/inventory/alerts';
  static const String reorderPoints = '/inventory/reorder-points';
  static const String stockMovements = '/inventory/movements';
  static const String inventoryCount = '/inventory/count';

  // المبيعات المتقدمة
  static const String salesAnalytics = '/sales/analytics';
  static const String promotions = '/promotions';
  static const String discounts = '/discounts';
  static const String refunds = '/refunds';
  static const String exchanges = '/exchanges';

  // الأدوات
  static const String tools = '/tools';
  static const String calculator = '/tools/calculator';
  static const String currencyConverter = '/tools/currency-converter';
  static const String qrGenerator = '/tools/qr-generator';
  static const String exportData = '/tools/export';
  static const String importData = '/tools/import';

  // الدعم والمساعدة
  static const String support = '/support';
  static const String faq = '/support/faq';
  static const String contactSupport = '/support/contact';
  static const String tutorials = '/support/tutorials';
  static const String documentation = '/support/docs';

  // الحسابات والمالية
  static const String accounts = '/accounts';
  static const String accountsReceivable = '/accounts/receivable';
  static const String accountsPayable = '/accounts/payable';
  static const String cashFlow = '/accounts/cash-flow';
  static const String journalEntries = '/accounts/journal';

  // الموردون
  static const String suppliers = '/suppliers';
  static const String suppliersList = '/suppliers/list';
  static const String supplierDetails = '/suppliers/:supplierId';
  static const String addSupplier = '/suppliers/add';
  static const String editSupplier = '/suppliers/edit/:supplierId';
  static const String purchaseOrders = '/purchase-orders';
  static const String createPurchaseOrder = '/purchase-orders/create';

  // المرتجعات والصيانة
  static const String returns = '/returns';
  static const String warranties = '/warranties';
  static const String maintenance = '/maintenance';

  // التكامل مع أنظمة خارجية
  static const String integrations = '/integrations';
  static const String apiKeys = '/integrations/api-keys';
  static const String webhooks = '/integrations/webhooks';

  // مراقبة الأداء
  static const String performance = '/performance';
  static const String systemHealth = '/system/health';
  static const String logs = '/system/logs';

  // الأمان
  static const String security = '/security';
  static const String permissions = '/security/permissions';
  static const String auditLog = '/security/audit-log';
  static const String sessions = '/security/sessions';

  // دالة مساعدة للحصول على المسار مع المعاملات
  static String getPathWithParams(String path, Map<String, String> params) {
    String result = path;
    params.forEach((key, value) {
      result = result.replaceAll(':$key', value);
    });
    return result;
  }

  // دالة للتحقق من وجود معاملات في المسار
  static bool hasParameters(String path) {
    return path.contains(':');
  }

  // دالة لاستخراج أسماء المعاملات من المسار
  static List<String> getParameterNames(String path) {
    final RegExp regex = RegExp(r':(\w+)');
    final Iterable<RegExpMatch> matches = regex.allMatches(path);
    return matches.map((match) => match.group(1)!).toList();
  }

  // مجموعات المسارات للتنظيم
  static const List<String> authRoutes = [
    splash,
    onboarding,
    login,
    register,
    otpVerification,
    forgotPassword,
  ];

  static const List<String> protectedRoutes = [
    home,
    dashboard,
    inventory,
    pos,
    customers,
    reports,
    settings,
  ];

  static const List<String> adminOnlyRoutes = [
    userManagement,
    branches,
    businessSettings,
    backupRestore,
  ];

  static const List<String> managerRoutes = [
    reports,
    analytics,
    userManagement,
    businessSettings,
  ];

  static const List<String> cashierRoutes = [
    pos,
    customers,
    inventory,
  ];

  // دالة للتحقق من إذن الوصول للمسار
  static bool canAccessRoute(String route, String userRole) {
    // المالك يمكنه الوصول لكل شيء
    if (userRole == 'owner') return true;

    // المدير يمكنه الوصول لمعظم المسارات عدا بعض الإعدادات الحساسة
    if (userRole == 'manager') {
      return !adminOnlyRoutes.contains(route) || managerRoutes.contains(route);
    }

    // الكاشير يمكنه الوصول لمسارات محددة
    if (userRole == 'cashier') {
      return cashierRoutes.contains(route) || authRoutes.contains(route);
    }

    // المحاسب يمكنه الوصول لمسارات المالية والعملاء
    if (userRole == 'accountant') {
      return route.startsWith('/customers') ||
          route.startsWith('/reports') ||
          route.startsWith('/accounts') ||
          authRoutes.contains(route);
    }

    // مسؤول المخزون يمكنه الوصول لمسارات المخزون
    if (userRole == 'inventory') {
      return route.startsWith('/inventory') ||
          route.startsWith('/suppliers') ||
          authRoutes.contains(route);
    }

    return false;
  }
}
