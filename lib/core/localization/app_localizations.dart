import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('ar', 'SA'),
    Locale('en', 'US'),
  ];

  late Map<String, String> _localizedStrings;

  Future<bool> load() async {
    final String jsonString = await rootBundle.loadString(
      'assets/locales/${locale.languageCode}.json',
    );
    final Map<String, dynamic> jsonMap = json.decode(jsonString);

    _localizedStrings = jsonMap.map((key, value) {
      return MapEntry(key, value.toString());
    });

    return true;
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  // الطريقة المختصرة للحصول على الترجمة
  String t(String key) => translate(key);

  // النصوص الأساسية
  String get appName => translate('app_name');
  String get welcome => translate('welcome');
  String get login => translate('login');
  String get logout => translate('logout');
  String get register => translate('register');
  String get email => translate('email');
  String get password => translate('password');
  String get phone => translate('phone');
  String get name => translate('name');

  // أزرار العمليات
  String get save => translate('save');
  String get cancel => translate('cancel');
  String get delete => translate('delete');
  String get edit => translate('edit');
  String get add => translate('add');
  String get search => translate('search');
  String get filter => translate('filter');
  String get refresh => translate('refresh');

  // حالات التحميل والرسائل
  String get loading => translate('loading');
  String get error => translate('error');
  String get success => translate('success');
  String get warning => translate('warning');
  String get info => translate('info');
  String get confirm => translate('confirm');
  String get yes => translate('yes');
  String get no => translate('no');
  String get ok => translate('ok');
  String get close => translate('close');
  String get back => translate('back');
  String get next => translate('next');
  String get previous => translate('previous');
  String get finish => translate('finish');

  // الأقسام الرئيسية
  String get dashboard => translate('dashboard');
  String get inventory => translate('inventory');
  String get sales => translate('sales');
  String get customers => translate('customers');
  String get reports => translate('reports');
  String get settings => translate('settings');
  String get profile => translate('profile');

  // إدارة المنتجات والمخزون
  String get products => translate('products');
  String get product => translate('product');
  String get category => translate('category');
  String get categories => translate('categories');
  String get price => translate('price');
  String get cost => translate('cost');
  String get quantity => translate('quantity');
  String get stock => translate('stock');
  String get lowStock => translate('low_stock');
  String get outOfStock => translate('out_of_stock');
  String get barcode => translate('barcode');
  String get scanBarcode => translate('scan_barcode');

  // المبيعات والعمليات التجارية
  String get sale => translate('sale');
  String get purchase => translate('purchase');
  String get customer => translate('customer');
  String get supplier => translate('supplier');
  String get total => translate('total');
  String get subtotal => translate('subtotal');
  String get tax => translate('tax');
  String get discount => translate('discount');
  String get paid => translate('paid');
  String get unpaid => translate('unpaid');
  String get cash => translate('cash');
  String get credit => translate('credit');
  String get card => translate('card');

  // التواريخ والأوقات
  String get date => translate('date');
  String get time => translate('time');
  String get today => translate('today');
  String get yesterday => translate('yesterday');
  String get thisWeek => translate('this_week');
  String get thisMonth => translate('this_month');
  String get thisYear => translate('this_year');

  // التقارير والإحصائيات
  String get dailySales => translate('daily_sales');
  String get monthlySales => translate('monthly_sales');
  String get yearlySales => translate('yearly_sales');
  String get profit => translate('profit');
  String get loss => translate('loss');
  String get revenue => translate('revenue');
  String get expenses => translate('expenses');
  String get balance => translate('balance');
  String get debt => translate('debt');
  String get creditLimit => translate('credit_limit');

  // المستندات والمطبوعات
  String get payment => translate('payment');
  String get receipt => translate('receipt');
  String get invoice => translate('invoice');
  String get print => translate('print');
  String get export => translate('export');
  String get import => translate('import');
  String get backup => translate('backup');
  String get restore => translate('restore');
  String get sync => translate('sync');

  // حالات الاتصال
  String get offline => translate('offline');
  String get online => translate('online');

  // الإعدادات
  String get language => translate('language');
  String get arabic => translate('arabic');
  String get english => translate('english');
  String get darkMode => translate('dark_mode');
  String get lightMode => translate('light_mode');
  String get notifications => translate('notifications');
  String get permissions => translate('permissions');

  // معلومات التطبيق
  String get about => translate('about');
  String get help => translate('help');
  String get contactUs => translate('contact_us');
  String get termsOfService => translate('terms_of_service');
  String get privacyPolicy => translate('privacy_policy');
  String get version => translate('version');
  String get update => translate('update');
  String get newVersionAvailable => translate('new_version_available');
  String get pleaseUpdate => translate('please_update');

  // رسائل الأخطاء والشبكة
  String get checkInternetConnection => translate('check_internet_connection');
  String get noInternet => translate('no_internet');
  String get connectionError => translate('connection_error');
  String get serverError => translate('server_error');
  String get somethingWentWrong => translate('something_went_wrong');
  String get tryAgain => translate('try_again');

  // رسائل التحقق من صحة البيانات
  String get fieldRequired => translate('field_required');
  String get invalidEmail => translate('invalid_email');
  String get invalidPhone => translate('invalid_phone');
  String get passwordTooShort => translate('password_too_short');
  String get passwordsDontMatch => translate('passwords_dont_match');

  // رسائل حالات العمليات
  String get loginFailed => translate('login_failed');
  String get loginSuccessful => translate('login_successful');
  String get logoutSuccessful => translate('logout_successful');
  String get accountCreated => translate('account_created');
  String get profileUpdated => translate('profile_updated');
  String get productAdded => translate('product_added');
  String get productUpdated => translate('product_updated');
  String get productDeleted => translate('product_deleted');
  String get saleCompleted => translate('sale_completed');
  String get customerAdded => translate('customer_added');
  String get customerUpdated => translate('customer_updated');
  String get paymentReceived => translate('payment_received');
  String get invoicePrinted => translate('invoice_printed');
  String get dataExported => translate('data_exported');
  String get backupCreated => translate('backup_created');
  String get dataRestored => translate('data_restored');
  String get syncCompleted => translate('sync_completed');

  // ميزات الذكاء الاصطناعي
  String get aiPrediction => translate('ai_prediction');
  String get recommendedProducts => translate('recommended_products');
  String get stockAlerts => translate('stock_alerts');
  String get salesForecast => translate('sales_forecast');
  String get bestSelling => translate('best_selling');
  String get topCustomers => translate('top_customers');

  // نقاط الولاء
  String get loyaltyPoints => translate('loyalty_points');
  String get redeemPoints => translate('redeem_points');
  String get pointsBalance => translate('points_balance');
  String get earnedPoints => translate('earned_points');
  String get redeemedPoints => translate('redeemed_points');

  // اتجاه النص (RTL/LTR)
  bool get isRTL => locale.languageCode == 'ar';
  TextDirection get textDirection => isRTL ? TextDirection.rtl : TextDirection.ltr;
  String? get fontFamily => isRTL ? 'Cairo' : null;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .any((supportedLocale) => supportedLocale.languageCode == locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

// Extension لسهولة الاستخدام
extension LocalizationExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
  String tr(String key) => AppLocalizations.of(this)!.translate(key);
}
