import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'route_names.dart';
import '../providers/app_providers.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/pos/presentation/pages/pos_page.dart';
import '../../features/inventory/presentation/pages/inventory_page.dart';
import '../../features/customers/presentation/pages/customers_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/sales/presentation/pages/sales_history_page.dart';
import '../../features/inventory/presentation/pages/stock_alerts_page.dart';
import '../../features/help/presentation/pages/help_page.dart';
// مزود التوجيه الأساسي
final appRouterProvider = Provider<GoRouter>((ref) {
  final currentUser = ref.watch(currentUserProvider);
  final appSettings = ref.watch(appSettingsProvider);

  return GoRouter(
    initialLocation: _getInitialLocation(currentUser, appSettings),
    redirect: (context, state) => _redirectLogic(state, currentUser, appSettings),
    routes: [
      // مسار البداية
      GoRoute(
        path: RouteNames.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),

      // مسارات المصادقة
      GoRoute(
        path: RouteNames.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: RouteNames.register,
        name: 'register',
        builder: (context, state) => Scaffold(
          body: Center(
            child: Text('صفحة التسجيل - قيد التطوير'),
          ),
        ),
      ),

      GoRoute(
        path: RouteNames.otpVerification,
        name: 'otp-verification',
        builder: (context, state) => Scaffold(
          body: Center(
            child: Text('صفحة تأكيد OTP - قيد التطوير'),
          ),
        ),
      ),

      // المسارات الرئيسية
      GoRoute(
        path: RouteNames.dashboard,
        name: 'dashboard',
        builder: (context, state) => const DashboardPage(),
        routes: [
          // المسارات الفرعية للوحة التحكم
          GoRoute(
            path: 'stats',
            name: 'dashboard-stats',
            builder: (context, state) => Scaffold(
              body: Center(
                child: Text('إحصائيات لوحة التحكم - قيد التطوير'),
              ),
            ),
          ),
        ],
      ),

      // إدارة المخزون
      GoRoute(
        path: RouteNames.inventory,
        name: 'inventory',
        builder: (context, state) => const InventoryPage(),
        routes: [
          GoRoute(
            path: 'add',
            name: 'add-product',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: const Text('إضافة منتج')),
              body: Center(
                child: Text('صفحة إضافة منتج - قيد التطوير'),
              ),
            ),
          ),
          GoRoute(
            path: 'product/:productId',
            name: 'product-details',
            builder: (context, state) {
              final productId = state.pathParameters['productId']!;
              return Scaffold(
                appBar: AppBar(title: const Text('تفاصيل المنتج')),
                body: Center(
                  child: Text('تفاصيل المنتج: $productId - قيد التطوير'),
                ),
              );
            },
          ),
          GoRoute(
            path: 'barcode-scanner',
            name: 'barcode-scanner',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('مسح الباركود')),
              body: Center(
                child: Text('صفحة مسح الباركود - قيد التطوير'),
              ),
            ),
          ),
        ],
      ),

      // نقاط البيع
      GoRoute(
        path: RouteNames.pos,
        name: 'pos',
        builder: (context, state) => const PosPage(),
        routes: [
          GoRoute(
            path: 'cart',
            name: 'cart',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('سلة المشتريات')),
              body: Center(
                child: Text('سلة المشتريات - قيد التطوير'),
              ),
            ),
          ),
          GoRoute(
            path: 'checkout',
            name: 'checkout',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('الدفع')),
              body: Center(
                child: Text('صفحة الدفع - قيد التطوير'),
              ),
            ),
          ),
          GoRoute(
            path: 'receipt/:saleId',
            name: 'receipt',
            builder: (context, state) {
              final saleId = state.pathParameters['saleId']!;
              return Scaffold(
                appBar: AppBar(title: const Text('الإيصال')),
                body: Center(
                  child: Text('إيصال البيع: $saleId - قيد التطوير'),
                ),
              );
            },
          ),
        ],
      ),

      // إدارة العملاء
      GoRoute(
        path: RouteNames.customers,
        name: 'customers',
        builder: (context, state) => const CustomersPage(),
        routes: [
          GoRoute(
            path: 'add',
            name: 'add-customer',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('إضافة عميل')),
              body: Center(
                child: Text('إضافة عميل جديد - قيد التطوير'),
              ),
            ),
          ),
          GoRoute(
            path: ':customerId',
            name: 'customer-details',
            builder: (context, state) {
              final customerId = state.pathParameters['customerId']!;
              return Scaffold(
                appBar: AppBar(title: const Text('تفاصيل العميل')),
                body: Center(
                  child: Text('تفاصيل العميل: $customerId - قيد التطوير'),
                ),
              );
            },
            routes: [
              GoRoute(
                path: 'transactions',
                name: 'customer-transactions',
                builder: (context, state) {
                  final customerId = state.pathParameters['customerId']!;
                  return Scaffold(
                    appBar: AppBar(title: const Text('معاملات العميل')),
                    body: Center(
                      child: Text('معاملات العميل: $customerId - قيد التطوير'),
                    ),
                  );
                },
              ),
              GoRoute(
                path: 'payment',
                name: 'customer-payment',
                builder: (context, state) {
                  final customerId = state.pathParameters['customerId']!;
                  return Scaffold(
                    appBar: AppBar(title: const Text('دفع العميل')),
                    body: Center(
                      child: Text('دفع للعميل: $customerId - قيد التطوير'),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),

      // التقارير
      GoRoute(
        path: RouteNames.reports,
        name: 'reports',
        builder: (context, state) => const ReportsPage(),
        routes: [
          GoRoute(
            path: 'sales',
            name: 'sales-reports',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('تقارير المبيعات')),
              body: Center(
                child: Text('تقارير المبيعات - قيد التطوير'),
              ),
            ),
          ),
          GoRoute(
            path: 'inventory',
            name: 'inventory-reports',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('تقارير المخزون')),
              body: Center(
                child: Text('تقارير المخزون - قيد التطوير'),
              ),
            ),
          ),
        ],
      ),

      // الإعدادات
      GoRoute(
        path: RouteNames.settings,
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
        routes: [
          GoRoute(
            path: 'profile',
            name: 'profile',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('الملف الشخصي')),
              body: Center(
                child: Text('الملف الشخصي - قيد التطوير'),
              ),
            ),
          ),
          GoRoute(
            path: 'app',
            name: 'app-settings',
            builder: (context, state) => Scaffold(
              appBar: AppBar(title: Text('إعدادات التطبيق')),
              body: Center(
                child: Text('إعدادات التطبيق - قيد التطوير'),
              ),
            ),
          ),
        ],
      ),

      // الصفحات الأخرى
      GoRoute(
        path: RouteNames.notifications,
        name: 'notifications',
        builder: (context, state) => const NotificationsPage(),
      ),

      GoRoute(
        path: RouteNames.salesHistory,
        name: 'sales-history',
        builder: (context, state) => const SalesHistoryPage(),
      ),

      GoRoute(
        path: RouteNames.stockAlerts,
        name: 'stock-alerts',
        builder: (context, state) => const StockAlertsPage(),
      ),

      GoRoute(
        path: RouteNames.help,
        name: 'help',
        builder: (context, state) => const HelpPage(),
      ),

      GoRoute(
        path: RouteNames.search,
        name: 'search',
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: Text('البحث')),
          body: Center(
            child: Text('البحث - قيد التطوير'),
          ),
        ),
      ),

      // صفحة الخطأ 404
      GoRoute(
        path: '/404',
        name: 'not-found',
        builder: (context, state) => Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  '404',
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
                Text('الصفحة غير موجودة'),
              ],
            ),
          ),
        ),
      ),
    ],

    // معالجة الأخطاء
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('خطأ في التوجيه: ${state.error}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(RouteNames.dashboard),
              child: const Text('العودة للوحة التحكم'),
            ),
          ],
        ),
      ),
    ),
  );
});

// منطق تحديد المسار الأولي
String _getInitialLocation(
  Map<String, dynamic>? currentUser,
  Map<String, dynamic> appSettings,
) {
  // إذا لم يكتمل المستخدم التعريف بالتطبيق
  if (!appSettings['onboardingCompleted']) {
    return RouteNames.splash;
  }

  // إذا لم يسجل المستخدم الدخول
  if (currentUser == null) {
    return RouteNames.login;
  }

  // المستخدم مسجل الدخول، اذهب للوحة التحكم
  return RouteNames.dashboard;
}

// منطق إعادة التوجيه
String? _redirectLogic(
  GoRouterState state,
  Map<String, dynamic>? currentUser,
  Map<String, dynamic> appSettings,
) {
  final location = state.matchedLocation;

  // التحقق من اكتمال التعريف بالتطبيق
  if (!appSettings['onboardingCompleted'] && location != RouteNames.splash) {
    return RouteNames.splash;
  }

  // التحقق من تسجيل الدخول
  final isLoggedIn = currentUser != null;
  final isAuthRoute = RouteNames.authRoutes.contains(location);
  final isProtectedRoute = RouteNames.protectedRoutes.any((route) =>
      location.startsWith(route));

  // إذا كان المستخدم غير مسجل الدخول ويحاول الوصول لصفحة محمية
  if (!isLoggedIn && isProtectedRoute) {
    return RouteNames.login;
  }

  // إذا كان المستخدم مسجل الدخول ويحاول الوصول لصفحة مصادقة
  if (isLoggedIn && isAuthRoute) {
    return RouteNames.dashboard;
  }

  // التحقق من صلاحيات الوصول
  if (isLoggedIn && isProtectedRoute) {
    final userRole = currentUser['userRole'] as String;
    if (!RouteNames.canAccessRoute(location, userRole)) {
      return RouteNames.dashboard; // إعادة توجيه للوحة التحكم إذا لم يكن لديه صلاحية
    }
  }

  return null; // لا حاجة لإعادة التوجيه
}

// دالة مساعدة للتنقل مع التحقق من الصلاحيات
void navigateWithPermissionCheck(
  BuildContext context,
  WidgetRef ref,
  String routeName,
) {
  final currentUser = ref.read(currentUserProvider);
  if (currentUser == null) {
    context.go(RouteNames.login);
    return;
  }

  final userRole = currentUser['userRole'] as String;
  if (RouteNames.canAccessRoute(routeName, userRole)) {
    context.go(routeName);
  } else {
    // إظهار رسالة عدم وجود صلاحية
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ليس لديك صلاحية للوصول إلى هذه الصفحة'),
        backgroundColor: Colors.red,
      ),
    );
  }
}
