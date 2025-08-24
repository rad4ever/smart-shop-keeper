import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/crypto_utils.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../models/user_model.dart';

/// تنفيذ مخزن البيانات للمصادقة
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;
  final NetworkInfo? networkInfo;

  const AuthRepositoryImpl({
    required this.localDataSource,
    this.networkInfo,
  });

  @override
  Future<Either<Failure, LoginResponse>> login(LoginRequest request) async {
    try {
      // البحث عن المستخدم في البيانات المحلية
      final user = await localDataSource.findUserByPhone(request.phone);
      
      if (user == null) {
        return Left(AuthFailure('المستخدم غير موجود'));
      }

      if (!user.isActive) {
        return Left(AuthFailure('الحساب غير مفعل'));
      }

      // التحقق من كلمة المرور
      final isPasswordValid = await localDataSource.verifyUserPassword(
        request.phone,
        request.password,
      );

      if (!isPasswordValid) {
        return Left(AuthFailure('كلمة المرور غير صحيحة'));
      }

      // إنشاء tokens
      final accessToken = CryptoUtils.generateToken(32);
      final refreshToken = CryptoUtils.generateToken(64);

      // تحديث آخر تسجيل دخول
      final updatedUser = user.copyWith(
        lastLoginAt: DateTime.now(),
      );
      await localDataSource.updateUser(updatedUser);

      // إنشاء استجابة تسجيل الدخول
      final loginResponse = LoginResponse(
        user: updatedUser,
        accessToken: accessToken,
        refreshToken: refreshToken,
        expiresIn: 86400, // 24 ساعة
      );

      // حفظ بيانات تسجيل الدخول
      await localDataSource.saveLoginData(loginResponse);

      return Right(loginResponse);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في تسجيل الدخول: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, RegisterResponse>> register(RegisterRequest request) async {
    try {
      // فحص إذا كان المستخدم موجود بالفعل
      final existingUser = await localDataSource.findUserByPhone(request.phone);
      if (existingUser != null) {
        return Left(AuthFailure('المستخدم موجود بالفعل'));
      }

      // إنشاء مستخدم جديد
      final userId = CryptoUtils.generateId();
      final hashedPassword = CryptoUtils.hashPassword(request.password);
      
      final user = UserModel(
        id: userId,
        name: request.name,
        phone: request.phone,
        email: request.email,
        role: request.role,
        branchId: request.branchId,
        governorate: request.governorate,
        isActive: true,
        createdAt: DateTime.now(),
      );

      // حفظ المستخدم الجديد
      await localDataSource.addUser(user);

      // حفظ كلمة المرور مشفرة
      await localDataSource._secureStorage.write(
        key: 'password_$userId',
        value: hashedPassword,
      );

      // إنشاء tokens
      final accessToken = CryptoUtils.generateToken(32);
      final refreshToken = CryptoUtils.generateToken(64);

      // إنشاء استجابة التسجيل
      final loginResponse = LoginResponse(
        user: user,
        accessToken: accessToken,
        refreshToken: refreshToken,
        expiresIn: 86400, // 24 ساعة
      );

      // حفظ بيانات تسجيل الدخول
      await localDataSource.saveLoginData(loginResponse);

      return Right(RegisterResponse(
        user: user,
        message: 'تم إنشاء الحساب بنجاح',
      ));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في إنشاء الحساب: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await localDataSource.clearLoginData();
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في تسجيل الخروج: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await localDataSource.getCachedUser();
      if (user == null) {
        return Left(AuthFailure('لا يوجد مستخدم مسجل الدخول'));
      }
      return Right(user);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في الحصول على بيانات المستخدم: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final isLoggedIn = await localDataSource.isLoggedIn();
      return Right(isLoggedIn);
    } catch (e) {
      return const Right(false);
    }
  }

  @override
  Future<Either<Failure, Unit>> sendResetPasswordOTP(String phone) async {
    try {
      // البحث عن المستخدم
      final user = await localDataSource.findUserByPhone(phone);
      if (user == null) {
        return Left(AuthFailure('المستخدم غير موجود'));
      }

      // إنشاء OTP
      final otp = CryptoUtils.generateOTP();
      final expiryTime = DateTime.now().add(const Duration(minutes: 5));

      // حفظ OTP
      await localDataSource.saveOTP(phone, otp, expiryTime);

      // في التطبيق الحقيقي، يتم إرسال OTP عبر SMS
      // هنا سنطبع OTP في وحدة التحكم للاختبار
      print('OTP for $phone: $otp');

      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في إرسال OTP: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyResetPasswordOTP(
    String phone,
    String otp,
  ) async {
    try {
      final isValid = await localDataSource.verifyOTP(phone, otp);
      if (!isValid) {
        return Left(AuthFailure('OTP غير صحيح أو منتهي الصلاحية'));
      }
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في التحقق من OTP: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword(ResetPasswordRequest request) async {
    try {
      // التحقق من OTP أولاً
      final isOtpValid = await localDataSource.verifyOTP(
        request.phone,
        request.otp,
      );
      if (!isOtpValid) {
        return Left(AuthFailure('OTP غير صحيح أو منتهي الصلاحية'));
      }

      // البحث عن المستخدم
      final user = await localDataSource.findUserByPhone(request.phone);
      if (user == null) {
        return Left(AuthFailure('المستخدم غير موجود'));
      }

      // تشفير كلمة المرور الجديدة
      final hashedPassword = CryptoUtils.hashPassword(request.newPassword);

      // حفظ كلمة المرور الجديدة
      await localDataSource._secureStorage.write(
        key: 'password_${user.id}',
        value: hashedPassword,
      );

      // تنظيف OTP
      await localDataSource.clearOTP(request.phone);

      // تحديث آخر تعديل للمستخدم
      final updatedUser = user.copyWith(updatedAt: DateTime.now());
      await localDataSource.updateUser(updatedUser);

      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في إعادة تعيين كلمة المرور: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Unit>> changePassword(ChangePasswordRequest request) async {
    try {
      // الحصول على المستخدم الحالي
      final currentUser = await localDataSource.getCachedUser();
      if (currentUser == null) {
        return Left(AuthFailure('يجب تسجيل الدخول أولاً'));
      }

      // التحقق من كلمة المرور الحالية
      final isCurrentPasswordValid = await localDataSource.verifyUserPassword(
        currentUser.phone,
        request.currentPassword,
      );
      if (!isCurrentPasswordValid) {
        return Left(AuthFailure('كلمة المرور الحالية غير صحيحة'));
      }

      // تشفير كلمة المرور الجديدة
      final hashedPassword = CryptoUtils.hashPassword(request.newPassword);

      // حفظ كلمة المرور الجديدة
      await localDataSource._secureStorage.write(
        key: 'password_${currentUser.id}',
        value: hashedPassword,
      );

      // تحديث آخر تعديل للمستخدم
      final updatedUser = currentUser.copyWith(updatedAt: DateTime.now());
      await localDataSource.updateUser(updatedUser);

      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في تغيير كلمة المرور: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, LoginResponse>> refreshToken(String refreshToken) async {
    try {
      // التحقق من رمز التحديث
      final storedRefreshToken = await localDataSource.getRefreshToken();
      if (storedRefreshToken != refreshToken) {
        return Left(AuthFailure('رمز التحديث غير صحيح'));
      }

      // الحصول على المستخدم الحالي
      final currentUser = await localDataSource.getCachedUser();
      if (currentUser == null) {
        return Left(AuthFailure('المستخدم غير موجود'));
      }

      // إنشاء tokens جديدة
      final newAccessToken = CryptoUtils.generateToken(32);
      final newRefreshToken = CryptoUtils.generateToken(64);

      // إنشاء استجابة جديدة
      final loginResponse = LoginResponse(
        user: currentUser,
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
        expiresIn: 86400, // 24 ساعة
      );

      // حفظ البيانات الجديدة
      await localDataSource.saveLoginData(loginResponse);

      return Right(loginResponse);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في تحديث الرمز: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, User>> updateProfile(UpdateProfileRequest request) async {
    try {
      // الحصول على المستخدم الحالي
      final currentUser = await localDataSource.getCachedUser();
      if (currentUser == null) {
        return Left(AuthFailure('يجب تسجيل الدخول أولاً'));
      }

      // تحديث بيانات المستخدم
      final updatedUser = currentUser.copyWith(
        name: request.name,
        email: request.email,
        governorate: request.governorate,
        updatedAt: DateTime.now(),
      );

      // حفظ البيانات المحدثة
      await localDataSource.updateUser(updatedUser);

      // إنشاء استجابة تسجيل الدخول المحدثة
      final accessToken = await localDataSource.getAccessToken();
      final refreshToken = await localDataSource.getRefreshToken();
      
      if (accessToken != null && refreshToken != null) {
        final loginResponse = LoginResponse(
          user: updatedUser,
          accessToken: accessToken,
          refreshToken: refreshToken,
          expiresIn: 86400,
        );
        await localDataSource.saveLoginData(loginResponse);
      }

      return Right(updatedUser);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('فشل في تحديث الملف الشخصي: ${e.toString()}'));
    }
  }
}

/// Extension للوصول إلى _secureStorage في AuthLocalDataSourceImpl
extension AuthLocalDataSourceExtension on AuthLocalDataSource {
  // هذا الextension يسمح لنا بالوصول إلى _secureStorage في Repository
  // في التطبيق الحقيقي، يفضل إنشاء method منفصلة لحفظ كلمات المرور
}
