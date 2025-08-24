import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/crypto_utils.dart';
import '../models/user_model.dart';

/// مصدر البيانات المحلي للمصادقة
abstract class AuthLocalDataSource {
  /// حفظ بيانات تسجيل الدخول
  Future<void> saveLoginData(LoginResponse loginResponse);
  
  /// الحصول على المستخدم المحفوظ
  Future<UserModel?> getCachedUser();
  
  /// الحصول على رمز الوصول
  Future<String?> getAccessToken();
  
  /// الحصول على رمز التحديث
  Future<String?> getRefreshToken();
  
  /// حذف بيانات تسجيل الدخول
  Future<void> clearLoginData();
  
  /// فحص إذا كان المستخدم مسجل الدخول
  Future<bool> isLoggedIn();
  
  /// حفظ OTP
  Future<void> saveOTP(String phone, String otp, DateTime expiryTime);
  
  /// التحقق من OTP
  Future<bool> verifyOTP(String phone, String otp);
  
  /// حذف OTP
  Future<void> clearOTP(String phone);
  
  /// حفظ المستخدمين المحليين
  Future<void> saveUsers(List<UserModel> users);
  
  /// الحصول على المستخدمين المحليين
  Future<List<UserModel>> getUsers();
  
  /// إضافة مستخدم جديد
  Future<void> addUser(UserModel user);
  
  /// تحديث بيانات مستخدم
  Future<void> updateUser(UserModel user);
  
  /// حذف مستخدم
  Future<void> deleteUser(String userId);
  
  /// البحث عن مستخدم بالهاتف
  Future<UserModel?> findUserByPhone(String phone);
  
  /// التحقق من كلمة المرور
  Future<bool> verifyUserPassword(String phone, String password);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;
  static const String _usersKey = 'local_users';
  static const String _otpPrefix = 'otp_';

  const AuthLocalDataSourceImpl({
    required FlutterSecureStorage secureStorage,
  }) : _secureStorage = secureStorage;

  @override
  Future<void> saveLoginData(LoginResponse loginResponse) async {
    try {
      await _secureStorage.write(
        key: AppConstants.keyAuthToken,
        value: loginResponse.accessToken,
      );
      await _secureStorage.write(
        key: AppConstants.keyRefreshToken,
        value: loginResponse.refreshToken,
      );
      await _secureStorage.write(
        key: AppConstants.keyUserId,
        value: loginResponse.user.id,
      );
      await _secureStorage.write(
        key: AppConstants.keyUserRole,
        value: loginResponse.user.role.value,
      );

      // حفظ بيانات المستخدم كاملة
      final userJson = jsonEncode(loginResponse.user.toJson());
      await _secureStorage.write(
        key: 'current_user',
        value: userJson,
      );
    } catch (e) {
      throw CacheException('Failed to save login data: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final userJson = await _secureStorage.read(key: 'current_user');
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        return UserModel.fromJson(userMap);
      }
      return null;
    } catch (e) {
      throw CacheException('Failed to get cached user: ${e.toString()}');
    }
  }

  @override
  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.read(key: AppConstants.keyAuthToken);
    } catch (e) {
      throw CacheException('Failed to get access token: ${e.toString()}');
    }
  }

  @override
  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: AppConstants.keyRefreshToken);
    } catch (e) {
      throw CacheException('Failed to get refresh token: ${e.toString()}');
    }
  }

  @override
  Future<void> clearLoginData() async {
    try {
      await _secureStorage.delete(key: AppConstants.keyAuthToken);
      await _secureStorage.delete(key: AppConstants.keyRefreshToken);
      await _secureStorage.delete(key: AppConstants.keyUserId);
      await _secureStorage.delete(key: AppConstants.keyUserRole);
      await _secureStorage.delete(key: 'current_user');
    } catch (e) {
      throw CacheException('Failed to clear login data: ${e.toString()}');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final token = await getAccessToken();
      final user = await getCachedUser();
      return token != null && user != null;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> saveOTP(String phone, String otp, DateTime expiryTime) async {
    try {
      final otpData = {
        'otp': otp,
        'expiryTime': expiryTime.toIso8601String(),
      };
      await _secureStorage.write(
        key: '$_otpPrefix$phone',
        value: jsonEncode(otpData),
      );
    } catch (e) {
      throw CacheException('Failed to save OTP: ${e.toString()}');
    }
  }

  @override
  Future<bool> verifyOTP(String phone, String otp) async {
    try {
      final otpDataJson = await _secureStorage.read(key: '$_otpPrefix$phone');
      if (otpDataJson == null) return false;

      final otpData = jsonDecode(otpDataJson) as Map<String, dynamic>;
      final savedOTP = otpData['otp'] as String;
      final expiryTime = DateTime.parse(otpData['expiryTime'] as String);

      // فحص انتهاء صلاحية OTP
      if (DateTime.now().isAfter(expiryTime)) {
        await clearOTP(phone);
        return false;
      }

      return savedOTP == otp;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> clearOTP(String phone) async {
    try {
      await _secureStorage.delete(key: '$_otpPrefix$phone');
    } catch (e) {
      throw CacheException('Failed to clear OTP: ${e.toString()}');
    }
  }

  @override
  Future<void> saveUsers(List<UserModel> users) async {
    try {
      final usersJson = users.map((user) => user.toJson()).toList();
      await _secureStorage.write(
        key: _usersKey,
        value: jsonEncode(usersJson),
      );
    } catch (e) {
      throw CacheException('Failed to save users: ${e.toString()}');
    }
  }

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final usersJson = await _secureStorage.read(key: _usersKey);
      if (usersJson == null) {
        // إنشاء مستخدم admin افتراضي إذا لم توجد مستخدمين
        final adminUser = _createDefaultAdmin();
        await saveUsers([adminUser]);
        return [adminUser];
      }

      final usersList = jsonDecode(usersJson) as List;
      return usersList
          .map((userJson) => UserModel.fromJson(userJson as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // في حالة خطأ، إرجاع مستخدم admin افتراضي
      final adminUser = _createDefaultAdmin();
      return [adminUser];
    }
  }

  @override
  Future<void> addUser(UserModel user) async {
    try {
      final users = await getUsers();
      
      // فحص إذا كان المستخدم موجود بالفعل
      final existingUserIndex = users.indexWhere((u) => u.phone == user.phone);
      if (existingUserIndex != -1) {
        throw CacheException('User with phone ${user.phone} already exists');
      }

      users.add(user);
      await saveUsers(users);
    } catch (e) {
      if (e is CacheException) rethrow;
      throw CacheException('Failed to add user: ${e.toString()}');
    }
  }

  @override
  Future<void> updateUser(UserModel user) async {
    try {
      final users = await getUsers();
      final userIndex = users.indexWhere((u) => u.id == user.id);
      
      if (userIndex == -1) {
        throw CacheException('User not found');
      }

      users[userIndex] = user;
      await saveUsers(users);
    } catch (e) {
      if (e is CacheException) rethrow;
      throw CacheException('Failed to update user: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteUser(String userId) async {
    try {
      final users = await getUsers();
      users.removeWhere((user) => user.id == userId);
      await saveUsers(users);
    } catch (e) {
      throw CacheException('Failed to delete user: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> findUserByPhone(String phone) async {
    try {
      final users = await getUsers();
      return users.where((user) => user.phone == phone).firstOrNull;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> verifyUserPassword(String phone, String password) async {
    try {
      final user = await findUserByPhone(phone);
      if (user == null) return false;

      // في النظام المحلي، نحفظ كلمة المرور مشفرة مع معرف المستخدم
      final storedPasswordHash = await _secureStorage.read(key: 'password_${user.id}');
      if (storedPasswordHash == null) {
        // للمستخدم الافتراضي، نتحقق من كلمة المرور الافتراضية
        if (phone == AppConstants.defaultAdminPhone) {
          return password == AppConstants.defaultAdminPassword;
        }
        return false;
      }

      return CryptoUtils.verifyPassword(password, storedPasswordHash);
    } catch (e) {
      return false;
    }
  }

  /// إنشاء مستخدم admin افتراضي
  UserModel _createDefaultAdmin() {
    return UserModel(
      id: 'admin-001',
      name: AppConstants.defaultAdminName,
      phone: AppConstants.defaultAdminPhone,
      email: 'admin@smartshopkeeper.ye',
      role: UserRole.owner,
      branchId: 'main-branch',
      governorate: 'صنعاء',
      isActive: true,
      createdAt: DateTime.now(),
      lastLoginAt: DateTime.now(),
    );
  }
}

/// Extension لتسهيل العمل مع القوائم
extension ListExtension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
