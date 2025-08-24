# Smart Shop Keeper - مرجع شامل للتطوير

## 📋 معلومات المشروع الأساسية

**اسم المشروع**: Smart Shop Keeper (محلك)  
**النوع**: تطبيق إدارة متاجر صغيرة مع ميزات ذكية  
**التقنية**: Flutter + Riverpod + Clean Architecture  
**الإصدار الحالي**: 1.0.0+1  
**مسار المشروع**: `C:\xampp\htdocs\smart_shop_keeper`  
**تاريخ إنشاء المشروع الجديد**: 2025-08-24  

## 🎯 الهدف النهائي

تطوير تطبيق احترافي شامل لإدارة المتاجر الصغيرة يتضمن:
- نظام إدارة المخزون مع مسح الباركود
- نظام نقاط البيع (POS) متكامل
- إدارة العملاء مع الحسابات الآجلة ونقاط الولاء
- تقارير وتحليلات ذكية
- ميزات الذكاء الاصطناعي للتنبؤ
- العمل دون اتصال مع المزامنة التلقائية
- دعم كامل للغة العربية مع واجهة RTL

## 📂 هيكل المشروع الحالي

```
smart_shop_keeper/
├── .env                           # متغيرات البيئة
├── pubspec.yaml                   # التبعيات (تم تحديثها)
├── assets/
│   ├── images/                    # الصور
│   ├── icons/                     # الأيقونات
│   └── locales/                   # ملفات الترجمة
│       ├── ar.json                # ✅ اللغة العربية
│       └── en.json                # ✅ اللغة الإنجليزية
├── lib/
│   ├── main.dart                  # ✅ الملف الرئيسي (محدث)
│   ├── core/                      # الوظائف الأساسية
│   │   ├── constants/
│   │   │   └── app_constants.dart # ✅ الثوابت
│   │   ├── errors/
│   │   │   ├── failures.dart      # ✅ معالجة الفشل
│   │   │   └── exceptions.dart    # ✅ الاستثناءات
│   │   ├── network/
│   │   │   └── api_client.dart    # ✅ عميل API متقدم
│   │   ├── theme/
│   │   │   └── app_theme.dart     # ✅ نظام السمات
│   │   ├── utils/                 # أدوات مساعدة (مطلوب)
│   │   └── localization/          # نظام التوطين (مطلوب)
│   ├── features/                  # الميزات (مطلوب إنشاؤها)
│   └── shared/                    # المكونات المشتركة (مطلوب)
└── fonts/                         # خطوط Cairo (مطلوب تنزيلها)
```

## ✅ ما تم إنجازه

### 1. البنية الأساسية
- [x] إنشاء مشروع Flutter جديد
- [x] تكوين pubspec.yaml مع جميع التبعيات
- [x] ملف .env للمتغيرات البيئية
- [x] هيكل المجلدات الأساسي

### 2. الوظائف الأساسية (Core)
- [x] `AppConstants` - الثوابت الشاملة
- [x] `Failures` - نظام معالجة الفشل
- [x] `Exceptions` - نظام الاستثناءات
- [x] `ApiClient` - عميل API متقدم مع:
  - التحقق من الاتصال
  - تجديد الرموز التلقائي
  - معالجة الأخطاء الشاملة
  - دعم رفع/تنزيل الملفات
- [x] `AppTheme` - نظام السمات الشامل مع:
  - دعم الوضع الفاتح والمظلم
  - تخصيص كامل للمكونات
  - دعم خط Cairo العربي

### 3. التوطين
- [x] ملفات ar.json و en.json بالترجمات الأساسية

### 4. ملف main.dart
- [x] إعداد Riverpod كنظام إدارة الحالة
- [x] تكوين التوطين والسمات
- [x] إعداد التوجيه مع GoRouter

## ✅ الحالة الحالية للمشروع (تحديث: 24 أغسطس 2025)

### 🎉 ما تم إنجازه مؤخراً:
- [x] **نظام التوطين المتكامل**: تم إنشاء `app_localizations.dart` بدعم كامل للعربية والإنجليزية
- [x] **الموفرون المشتركون**: تم إنشاء `app_providers.dart` مع جميع المزودات المطلوبة
- [x] **نظام السمات المتقدم**: تم تطوير `app_theme.dart` مع دعم الوضعين الفاتح والمظلم
- [x] **نظام التوجيه المتقدم**: تم بناء `app_router.dart` و `route_names.dart` مع حماية المسارات
- [x] **صفحة لوحة التحكم الاحترافية**: واجهة مستخدم متكاملة مع الإحصائيات والإجراءات السريعة
- [x] **صفحة تسجيل الدخول**: نموذج تسجيل دخول تفاعلي مع نظام تجريبي
- [x] **صفحة البداية (Splash)**: مع انيميشن وإدارة التنقل الأولي
- [x] **جميع الصفحات الأساسية**: تم إنشاء صفحات placeholder لجميع الوظائف
- [x] **تشغيل ناجح على الويب**: التطبيق يعمل بنجاح على متصفح Chrome
- [x] **بنية مجلدات احترافية**: هيكل مشروع منظم ومتسق

### 🔄 الأولوية التالية (المرحلة الحالية):
- [ ] **نظام المصادقة الكامل**: تسجيل المستخدمين + إدارة كلمات المرور
- [ ] **مستخدم Admin افتراضي**: لتسهيل الاختبار والتطوير
- [ ] **تخصيص البيانات لليمن**: العملة + التوقيت المحلي + معلومات خاصة باليمن
- [ ] **قاعدة بيانات محلية**: SQLite مع Hive للتخزين المحلي
- [ ] **إدارة المستخدمين المتقدمة**: أدوار وصلاحيات شاملة

## 🔄 ما يجب إنجازه (مرتب حسب الأولوية)

### المرحلة 1: إكمال البنية الأساسية
1. **نظام التوطين**
   ```dart
   // lib/core/localization/app_localizations.dart
   // lib/core/localization/app_localizations_delegate.dart
   ```

2. **الموفرون المشتركون**
   ```dart
   // lib/shared/providers/app_providers.dart
   // lib/shared/providers/theme_provider.dart
   // lib/shared/providers/locale_provider.dart
   ```

3. **نظام التوجيه**
   ```dart
   // lib/shared/router/app_router.dart
   // lib/shared/router/route_names.dart
   ```

### المرحلة 2: نظام المصادقة
```dart
// lib/features/auth/
├── domain/
│   ├── entities/user.dart
│   ├── repositories/auth_repository.dart
│   └── usecases/
│       ├── login.dart
│       ├── register.dart
│       └── verify_otp.dart
├── data/
│   ├── models/user_model.dart
│   ├── datasources/
│   │   ├── auth_local_data_source.dart
│   │   └── auth_remote_data_source.dart
│   └── repositories/auth_repository_impl.dart
└── presentation/
    ├── providers/auth_providers.dart
    ├── pages/
    │   ├── login_page.dart
    │   ├── register_page.dart
    │   └── otp_verification_page.dart
    └── widgets/
        ├── custom_text_field.dart
        └── loading_button.dart
```

### المرحلة 3: لوحة التحكم الرئيسية
```dart
// lib/features/dashboard/
├── domain/
│   ├── entities/dashboard_stats.dart
│   └── repositories/dashboard_repository.dart
├── data/
│   ├── models/dashboard_stats_model.dart
│   └── repositories/dashboard_repository_impl.dart
└── presentation/
    ├── providers/dashboard_providers.dart
    ├── pages/dashboard_page.dart
    └── widgets/
        ├── stats_card.dart
        ├── quick_actions.dart
        └── recent_transactions.dart
```

### المرحلة 4: إدارة المخزون
```dart
// lib/features/inventory/
├── domain/
│   ├── entities/
│   │   ├── product.dart
│   │   ├── category.dart
│   │   └── stock_adjustment.dart
│   ├── repositories/inventory_repository.dart
│   └── usecases/
│       ├── get_products.dart
│       ├── add_product.dart
│       ├── update_product.dart
│       ├── delete_product.dart
│       └── update_stock.dart
├── data/
│   ├── models/
│   │   ├── product_model.dart
│   │   ├── category_model.dart
│   │   └── stock_adjustment_model.dart
│   ├── datasources/
│   │   ├── inventory_local_data_source.dart
│   │   └── inventory_remote_data_source.dart
│   └── repositories/inventory_repository_impl.dart
└── presentation/
    ├── providers/inventory_providers.dart
    ├── pages/
    │   ├── inventory_page.dart
    │   ├── product_details_page.dart
    │   ├── add_product_page.dart
    │   └── barcode_scanner_page.dart
    └── widgets/
        ├── product_card.dart
        ├── category_dropdown.dart
        ├── stock_alert_badge.dart
        └── barcode_scanner_widget.dart
```

### المرحلة 5: نظام المبيعات (POS)
```dart
// lib/features/sales/
├── domain/
│   ├── entities/
│   │   ├── sale.dart
│   │   ├── sale_item.dart
│   │   └── receipt.dart
│   ├── repositories/sales_repository.dart
│   └── usecases/
│       ├── create_sale.dart
│       ├── get_sales.dart
│       ├── get_sale_by_id.dart
│       └── generate_receipt.dart
├── data/
│   ├── models/
│   │   ├── sale_model.dart
│   │   ├── sale_item_model.dart
│   │   └── receipt_model.dart
│   ├── datasources/
│   │   ├── sales_local_data_source.dart
│   │   └── sales_remote_data_source.dart
│   └── repositories/sales_repository_impl.dart
└── presentation/
    ├── providers/
    │   ├── pos_providers.dart
    │   └── cart_providers.dart
    ├── pages/
    │   ├── pos_page.dart
    │   ├── cart_page.dart
    │   └── receipt_page.dart
    └── widgets/
        ├── product_search.dart
        ├── cart_item.dart
        ├── payment_method_selector.dart
        └── receipt_widget.dart
```

### المرحلة 6: إدارة العملاء
```dart
// lib/features/customers/
├── domain/
│   ├── entities/
│   │   ├── customer.dart
│   │   ├── customer_transaction.dart
│   │   └── loyalty_points.dart
│   ├── repositories/customers_repository.dart
│   └── usecases/
│       ├── get_customers.dart
│       ├── add_customer.dart
│       ├── update_customer.dart
│       ├── get_customer_transactions.dart
│       └── update_loyalty_points.dart
└── presentation/
    ├── providers/customers_providers.dart
    ├── pages/
    │   ├── customers_page.dart
    │   ├── customer_details_page.dart
    │   └── add_customer_page.dart
    └── widgets/
        ├── customer_card.dart
        ├── transaction_history.dart
        └── loyalty_points_display.dart
```

### المرحلة 7: التقارير والتحليلات
```dart
// lib/features/reports/
├── domain/
│   ├── entities/
│   │   ├── sales_report.dart
│   │   ├── inventory_report.dart
│   │   └── customer_report.dart
│   └── usecases/
│       ├── generate_sales_report.dart
│       ├── generate_inventory_report.dart
│       └── export_report.dart
└── presentation/
    ├── providers/reports_providers.dart
    ├── pages/
    │   ├── reports_page.dart
    │   ├── sales_analytics_page.dart
    │   └── inventory_analytics_page.dart
    └── widgets/
        ├── chart_widget.dart
        ├── report_filter.dart
        └── export_button.dart
```

## 🔧 التفاصيل التقنية المهمة

### التبعيات المثبتة
```yaml
dependencies:
  flutter_riverpod: ^2.4.0        # إدارة الحالة
  go_router: ^12.0.0              # التوجيه
  dio: ^5.3.0                     # شبكة HTTP
  flutter_secure_storage: ^9.0.0  # التخزين الآمن
  connectivity_plus: ^5.0.0       # التحقق من الاتصال
  internet_connection_checker: ^1.0.0+1
  flutter_dotenv: ^5.1.0          # متغيرات البيئة
  intl: 0.20.2                    # التوطين
  dartz: ^0.10.1                  # البرمجة الوظيفية
  equatable: ^2.0.5               # مقارنة الكائنات
  uuid: ^4.0.0                    # معرفات فريدة
  flutter_svg: ^2.0.0             # دعم SVG
  cached_network_image: ^3.3.0    # تخزين مؤقت للصور

dev_dependencies:
  build_runner: ^2.4.0            # توليد الكود
  riverpod_generator: ^2.3.0      # توليد موفري Riverpod
  json_serializable: ^6.7.0       # تسلسل JSON
  mocktail: ^1.0.0                # اختبارات وهمية
```

### ملف .env
```env
# API Configuration
API_BASE_URL=https://api.smartshopkeeper.com/v1
API_TIMEOUT=30000

# App Configuration
APP_NAME=محلك - Smart Shop Keeper
APP_VERSION=1.0.0
DEBUG_MODE=true

# Features Flags
ENABLE_AI_FEATURES=true
ENABLE_OFFLINE_MODE=true
ENABLE_BIOMETRIC_AUTH=true
```

### متغيرات مهمة في AppConstants
- `defaultTaxRate`: 0.05 (ضريبة القيمة المضافة5%)
- `maxDiscountPercent`: 50.0
- `stockAlertThreshold`: 5
- `phoneNumberPrefix`: "01" (للأرقام اليمن)
- `currencySymbol`: "ر.ي"

## 🎨 نظام الألوان المعتمد

```dart
// الألوان الأساسية
primaryColor: Color(0xFF2E7D32)        // أخضر غامق
primaryLightColor: Color(0xFF4CAF50)   // أخضر فاتح  
secondaryColor: Color(0xFF1976D2)      // أزرق
accentColor: Color(0xFFFF9800)         // برتقالي
errorColor: Color(0xFFD32F2F)          // أحمر
successColor: Color(0xFF4CAF50)        // أخضر
```

## 🗂️ قاعدة البيانات المقترحة

### الجداول الأساسية:
1. **users** - المستخدمون
2. **branches** - الفروع
3. **categories** - فئات المنتجات
4. **products** - المنتجات
5. **customers** - العملاء
6. **sales** - المبيعات
7. **sale_items** - عناصر المبيعات
8. **customer_transactions** - معاملات العملاء
9. **stock_adjustments** - تعديلات المخزون
10. **loyalty_points** - نقاط الولاء

## 🔐 نظام المصادقة المقترح

1. **تسجيل الدخول برقم الهاتف + OTP**
2. **دعم البصمة/Face ID** (اختياري)
3. **نظام الأدوار**: (مالك، مدير، كاشير، محاسب، مخزون)
4. **JWT Tokens** مع تجديد تلقائي
5. **تشفير البيانات الحساسة**

## 📱 واجهات المستخدم المطلوبة

### الشاشات الأساسية:
1. **Splash Screen** - شاشة البداية
2. **Onboarding** - التعريف بالتطبيق
3. **Login/Register** - تسجيل الدخول
4. **Dashboard** - لوحة التحكم الرئيسية
5. **POS** - نقطة البيع
6. **Inventory** - إدارة المخزون
7. **Customers** - إدارة العملاء
8. **Reports** - التقارير
9. **Settings** - الإعدادات

### المكونات المشتركة:
1. **CustomAppBar** - شريط تطبيق مخصص
2. **CustomTextField** - حقل نص مخصص
3. **LoadingButton** - زر مع حالة تحميل
4. **EmptyState** - حالة فارغة
5. **ErrorState** - حالة خطأ
6. **ConfirmDialog** - حوار تأكيد
7. **CustomBottomSheet** - ورقة سفلية مخصصة

## 🧪 استراتيجية الاختبار

1. **Unit Tests** - اختبارات الوحدة للـ UseCases
2. **Widget Tests** - اختبارات واجهة المستخدم
3. **Integration Tests** - اختبارات التكامل
4. **Golden Tests** - اختبارات المظهر المرئي

## 📦 استراتيجية البناء والنشر

### بيئات التطوير:
- **Development** - بيئة التطوير
- **Staging** - بيئة الاختبار
- **Production** - بيئة الإنتاج

### خطة النشر:
1. **Alpha** - اختبار داخلي
2. **Beta** - اختبار مع عملاء محدودين
3. **Release** - إصدار عام

## 🐛 مشاكل محتملة وحلولها

### 1. مشكلة خط Cairo
**المشكلة**: خطوط Cairo غير موجودة
**الحل**: تنزيل خطوط Cairo ووضعها في مجلد `/fonts`

### 2. مشكلة التوطين
**المشكلة**: AppLocalizations غير موجود
**الحل**: إنشاء نظام التوطين المخصص أو استخدام Flutter Intl

### 3. مشكلة قاعدة البيانات المحلية
**المشكلة**: عدم وجود قاعدة بيانات محلية
**الحل**: تنفيذ Isar أو Hive للتخزين المحلي

## 📞 معلومات الاتصال والدعم

- **المطور**: تم إنشاؤه بواسطة Claude AI
- **التاريخ**: 24 أغسطس 2025
- **المستودع**: محلي في `C:\xampp\htdocs\smart_shop_keeper`

## 🔄 الخطوات التالية الفورية

1. **إنشاء نظام التوطين** (`app_localizations.dart`)
2. **إنشاء الموفرون المشتركون** (`app_providers.dart`)
3. **إنشاء نظام التوجيه** (`app_router.dart`)
4. **تنزيل خطوط Cairo** ووضعها في `/fonts`
5. **اختبار تشغيل التطبيق** للتأكد من البنية الأساسية
6. **بدء تطوير ميزة المصادقة**

## ⚠️ ملاحظات مهمة

- التطبيق يستخدم **Clean Architecture** مع **Riverpod**
- جميع النصوص باللغة العربية تدعم **RTL**
- النظام مصمم للعمل **دون اتصال** مع مزامنة لاحقة
- يجب اختبار التطبيق على **أجهزة منخفضة المواصفات**
- الأمان أولوية قصوى مع **تشفير البيانات الحساسة**

---

**آخر تحديث**: 2025-08-24 في 15:29 UTC  
**الحالة**: البنية الأساسية مكتملة، جاهز لتطوير الميزات**
