import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_constants.dart';

class AppTheme {
  // الألوان الأساسية
  static const Color primaryColor = Color(0xFF2E7D32); // أخضر غامق
  static const Color primaryLightColor = Color(0xFF4CAF50); // أخضر فاتح
  static const Color secondaryColor = Color(0xFF1976D2); // أزرق
  static const Color accentColor = Color(0xFFFF9800); // برتقالي
  static const Color errorColor = Color(0xFFD32F2F); // أحمر
  static const Color warningColor = Color(0xFFFF9800); // برتقالي
  static const Color successColor = Color(0xFF4CAF50); // أخضر
  static const Color infoColor = Color(0xFF2196F3); // أزرق فاتح
  
  // الألوان المحايدة
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color dividerColor = Color(0xFFE0E0E0);
  static const Color shadowColor = Color(0x1A000000);
  
  // ألوان النصوص
  static const Color textPrimaryColor = Color(0xFF212121);
  static const Color textSecondaryColor = Color(0xFF757575);
  static const Color textDisabledColor = Color(0xFFBDBDBD);
  static const Color textOnPrimaryColor = Color(0xFFFFFFFF);
  
  // السمة الفاتحة
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // نظام الألوان
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        onPrimary: textOnPrimaryColor,
        primaryContainer: primaryLightColor,
        onPrimaryContainer: textPrimaryColor,
        secondary: secondaryColor,
        onSecondary: textOnPrimaryColor,
        secondaryContainer: Color(0xFFE3F2FD),
        onSecondaryContainer: textPrimaryColor,
        tertiary: accentColor,
        onTertiary: textOnPrimaryColor,
        error: errorColor,
        onError: textOnPrimaryColor,
        errorContainer: Color(0xFFFFEBEE),
        onErrorContainer: textPrimaryColor,
        surface: surfaceColor,
        onSurface: textPrimaryColor,
        surfaceContainerHighest: backgroundColor,
        onSurfaceVariant: textSecondaryColor,
        outline: dividerColor,
        shadow: shadowColor,
      ),
      
      // خط النص الأساسي
      // // fontFamily: 'Cairo', // معلق مؤقتاً
      
      // أنماط النصوص
      textTheme: _buildTextTheme(textPrimaryColor, textSecondaryColor),
      
      // شريط التطبيق
      appBarTheme: const AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: surfaceColor,
        foregroundColor: textPrimaryColor,
        centerTitle: true,
        titleTextStyle: TextStyle(
          // // fontFamily: 'Cairo',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textPrimaryColor,
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      
      // البطاقات
      cardTheme: CardThemeData(
        elevation: 2,
        shadowColor: shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
        color: cardColor,
      ),
      
      // الأزرار المرتفعة
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shadowColor: shadowColor,
          backgroundColor: primaryColor,
          foregroundColor: textOnPrimaryColor,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.largePadding,
            vertical: AppConstants.defaultPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          textStyle: const TextStyle(
            // fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // الأزرار المحاطة
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.largePadding,
            vertical: AppConstants.defaultPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          side: const BorderSide(color: primaryColor),
          textStyle: const TextStyle(
            // fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // الأزرار النصية
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.defaultPadding,
            vertical: AppConstants.smallPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
          ),
          textStyle: const TextStyle(
            // fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // حقول الإدخال
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: backgroundColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.defaultPadding,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: dividerColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: dividerColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        labelStyle: const TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 16,
          color: textSecondaryColor,
        ),
        hintStyle: const TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 16,
          color: textDisabledColor,
        ),
        errorStyle: const TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 14,
          color: errorColor,
        ),
      ),
      
      // مؤشر التقدم
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primaryColor,
        linearTrackColor: dividerColor,
        circularTrackColor: dividerColor,
      ),
      
      // الشرائح السفلية
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondaryColor,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),
      
      // القوائم المنسدلة
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: backgroundColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppConstants.defaultPadding,
            vertical: AppConstants.defaultPadding,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            borderSide: const BorderSide(color: dividerColor),
          ),
        ),
      ),
      
      // مربعات الحوار
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
        ),
        elevation: 8,
        backgroundColor: surfaceColor,
        titleTextStyle: const TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textPrimaryColor,
        ),
        contentTextStyle: const TextStyle(
          // fontFamily: 'Cairo',
          fontSize: 16,
          color: textSecondaryColor,
        ),
      ),
      
      // الشرائح الجانبية
      drawerTheme: const DrawerThemeData(
        backgroundColor: surfaceColor,
        elevation: 8,
      ),
      
      // التبديل
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryColor;
          }
          return textDisabledColor;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryLightColor.withOpacity(0.5);
          }
          return dividerColor;
        }),
      ),
      
      // أزرار الاختيار
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryColor;
          }
          return textDisabledColor;
        }),
      ),
      
      // مربعات الاختيار
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryColor;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(textOnPrimaryColor),
        side: const BorderSide(color: dividerColor, width: 2),
      ),
      
      // أشرطة التمرير
      scrollbarTheme: const ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(textDisabledColor),
        trackColor: WidgetStatePropertyAll(dividerColor),
        radius: Radius.circular(4),
        thickness: WidgetStatePropertyAll(8),
      ),
      
      // الظلال
      shadowColor: shadowColor,
      
      // الفاصلات
      dividerTheme: const DividerThemeData(
        color: dividerColor,
        thickness: 1,
      ),
    );
  }
  
  // السمة المظلمة
  static ThemeData get darkTheme {
    const Color darkPrimaryColor = Color(0xFF81C784);
    const Color darkBackgroundColor = Color(0xFF121212);
    const Color darkSurfaceColor = Color(0xFF1E1E1E);
    const Color darkCardColor = Color(0xFF2D2D2D);
    const Color darkTextPrimaryColor = Color(0xFFFFFFFF);
    const Color darkTextSecondaryColor = Color(0xFFB3B3B3);
    const Color darkDividerColor = Color(0xFF404040);
    
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // نظام الألوان المظلم
      colorScheme: const ColorScheme.dark(
        primary: darkPrimaryColor,
        onPrimary: Color(0xFF000000),
        primaryContainer: primaryColor,
        onPrimaryContainer: darkTextPrimaryColor,
        secondary: Color(0xFF64B5F6),
        onSecondary: Color(0xFF000000),
        secondaryContainer: Color(0xFF1E3A5F),
        onSecondaryContainer: darkTextPrimaryColor,
        tertiary: Color(0xFFFFB74D),
        onTertiary: Color(0xFF000000),
        error: Color(0xFFEF5350),
        onError: Color(0xFF000000),
        errorContainer: Color(0xFF4A1E1E),
        onErrorContainer: darkTextPrimaryColor,
        surface: darkSurfaceColor,
        onSurface: darkTextPrimaryColor,
        surfaceContainerHighest: darkBackgroundColor,
        onSurfaceVariant: darkTextSecondaryColor,
        outline: darkDividerColor,
        shadow: Colors.black54,
      ),
      
      // خط النص الأساسي
      // fontFamily: 'Cairo',
      
      // أنماط النصوص
      textTheme: _buildTextTheme(darkTextPrimaryColor, darkTextSecondaryColor),
      
      // تخصيص السمة المظلمة...
      // (يمكن إضافة المزيد من التخصيصات هنا)
    );
  }
  
  static TextTheme _buildTextTheme(Color primaryColor, Color secondaryColor) {
    return TextTheme(
      // العناوين
      headlineLarge: TextStyle(
        // // fontFamily: 'Cairo', // مؤقتاً حتى يتم إضافة ملف الخط
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.2,
      ),
      headlineMedium: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: primaryColor,
        height: 1.3,
      ),
      headlineSmall: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: primaryColor,
        height: 1.3,
      ),
      
      // العناوين الفرعية
      titleLarge: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: primaryColor,
        height: 1.4,
      ),
      titleMedium: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: primaryColor,
        height: 1.4,
      ),
      titleSmall: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primaryColor,
        height: 1.4,
      ),
      
      // النصوص العادية
      bodyLarge: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: primaryColor,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: secondaryColor,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: secondaryColor,
        height: 1.5,
      ),
      
      // التسميات
      labelLarge: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primaryColor,
        height: 1.4,
      ),
      labelMedium: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: secondaryColor,
        height: 1.4,
      ),
      labelSmall: TextStyle(
        // fontFamily: 'Cairo',
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: secondaryColor,
        height: 1.4,
      ),
    );
  }
}
