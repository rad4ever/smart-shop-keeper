import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

/// خدمات التشفير والأمان
class CryptoUtils {
  static const String _chars = 
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890!@#\$%^&*()';
  static final Random _rnd = Random();

  /// تشفير كلمة المرور باستخدام SHA-256
  static String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// التحقق من كلمة المرور
  static bool verifyPassword(String password, String hashedPassword) {
    return hashPassword(password) == hashedPassword;
  }

  /// توليد كلمة مرور آمنة
  static String generateSecurePassword({int length = 12}) {
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length)),
      ),
    );
  }

  /// توليد رمز OTP
  static String generateOTP({int length = 6}) {
    const chars = '0123456789';
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => chars.codeUnitAt(_rnd.nextInt(chars.length)),
      ),
    );
  }

  /// توليد معرف فريد
  static String generateUniqueId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = _rnd.nextInt(999999);
    return '${timestamp}_$random';
  }

  /// توليد رمز مصادقة
  static String generateToken({int length = 32}) {
    const chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => chars.codeUnitAt(_rnd.nextInt(chars.length)),
      ),
    );
  }

  /// تشفير النص باستخدام Base64
  static String encodeBase64(String text) {
    final bytes = utf8.encode(text);
    return base64.encode(bytes);
  }

  /// فك تشفير النص من Base64
  static String decodeBase64(String encodedText) {
    final bytes = base64.decode(encodedText);
    return utf8.decode(bytes);
  }

  /// فحص قوة كلمة المرور
  static PasswordStrength checkPasswordStrength(String password) {
    int score = 0;

    // طول كلمة المرور
    if (password.length >= 8) score++;
    if (password.length >= 12) score++;

    // احتواء على أحرف صغيرة
    if (password.contains(RegExp(r'[a-z]'))) score++;

    // احتواء على أحرف كبيرة
    if (password.contains(RegExp(r'[A-Z]'))) score++;

    // احتواء على أرقام
    if (password.contains(RegExp(r'[0-9]'))) score++;

    // احتواء على رموز خاصة
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;

    // عدم تكرار الأحرف
    if (password.length == password.runes.toSet().length) score++;

    switch (score) {
      case 0:
      case 1:
      case 2:
        return PasswordStrength.weak;
      case 3:
      case 4:
        return PasswordStrength.medium;
      case 5:
      case 6:
        return PasswordStrength.strong;
      case 7:
      default:
        return PasswordStrength.veryStrong;
    }
  }

  /// فحص صحة رقم الهاتف اليمني
  static bool isValidYemeniPhone(String phone) {
    // إزالة المسافات والرموز
    phone = phone.replaceAll(RegExp(r'[^\d]'), '');
    
    // إزالة رمز الدولة إذا كان موجوداً
    if (phone.startsWith('967')) {
      phone = phone.substring(3);
    } else if (phone.startsWith('+967')) {
      phone = phone.substring(4);
    }

    // فحص الطول (9 أرقام)
    if (phone.length != 9) return false;

    // فحص البادئات المقبولة
    final validPrefixes = ['70', '71', '73', '77', '78'];
    return validPrefixes.any((prefix) => phone.startsWith(prefix));
  }

  /// تنسيق رقم الهاتف اليمني
  static String formatYemeniPhone(String phone) {
    phone = phone.replaceAll(RegExp(r'[^\d]'), '');
    
    if (phone.startsWith('967')) {
      phone = phone.substring(3);
    } else if (phone.startsWith('+967')) {
      phone = phone.substring(4);
    }

    if (phone.length == 9) {
      return '${phone.substring(0, 3)} ${phone.substring(3, 6)} ${phone.substring(6)}';
    }

    return phone;
  }

  /// فحص صحة البريد الإلكتروني
  static bool isValidEmail(String email) {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email);
  }

  /// إنشاء hash للملف للتحقق من التكامل
  static String generateFileHash(List<int> fileBytes) {
    final digest = sha256.convert(fileBytes);
    return digest.toString();
  }
}

/// قوة كلمة المرور
enum PasswordStrength {
  weak('ضعيف', 'weak'),
  medium('متوسط', 'medium'),
  strong('قوي', 'strong'),
  veryStrong('قوي جداً', 'very_strong');

  const PasswordStrength(this.arabicName, this.englishName);
  final String arabicName;
  final String englishName;
}
