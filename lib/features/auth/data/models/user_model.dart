import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.g.dart';

/// نموذج بيانات المستخدم مع دعم JSON
@JsonSerializable()
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.phone,
    super.email,
    required super.role,
    super.branchId,
    super.governorate,
    super.isActive = true,
    required super.createdAt,
    super.lastLoginAt,
    super.profileImageUrl,
  });

  /// إنشاء UserModel من JSON
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// تحويل UserModel إلى JSON
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// إنشاء UserModel من User entity
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      name: user.name,
      phone: user.phone,
      email: user.email,
      role: user.role,
      branchId: user.branchId,
      governorate: user.governorate,
      isActive: user.isActive,
      createdAt: user.createdAt,
      lastLoginAt: user.lastLoginAt,
      profileImageUrl: user.profileImageUrl,
    );
  }

  /// تحويل إلى User entity
  User toEntity() {
    return User(
      id: id,
      name: name,
      phone: phone,
      email: email,
      role: role,
      branchId: branchId,
      governorate: governorate,
      isActive: isActive,
      createdAt: createdAt,
      lastLoginAt: lastLoginAt,
      profileImageUrl: profileImageUrl,
    );
  }

  /// إنشاء نسخة محدثة
  UserModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    UserRole? role,
    String? branchId,
    String? governorate,
    bool? isActive,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    String? profileImageUrl,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      role: role ?? this.role,
      branchId: branchId ?? this.branchId,
      governorate: governorate ?? this.governorate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }

  /// إنشاء المستخدم الافتراضي (Admin)
  factory UserModel.defaultAdmin() {
    return UserModel(
      id: 'admin-001',
      name: 'مدير النظام',
      phone: '777123456',
      email: 'admin@smartshopkeeper.com',
      role: UserRole.owner,
      branchId: 'main-branch',
      governorate: 'صنعاء',
      isActive: true,
      createdAt: DateTime.now(),
      lastLoginAt: DateTime.now(),
    );
  }
}

/// نموذج طلب تسجيل الدخول
@JsonSerializable()
class LoginRequest {
  final String phone;
  final String password;
  final String? deviceId;
  final String? deviceName;

  const LoginRequest({
    required this.phone,
    required this.password,
    this.deviceId,
    this.deviceName,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

/// نموذج استجابة تسجيل الدخول
@JsonSerializable()
class LoginResponse {
  final UserModel user;
  final String accessToken;
  final String refreshToken;
  final DateTime expiresAt;

  const LoginResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

/// نموذج طلب التسجيل
@JsonSerializable()
class RegisterRequest {
  final String name;
  final String phone;
  final String? email;
  final String password;
  final UserRole role;
  final String? governorate;

  const RegisterRequest({
    required this.name,
    required this.phone,
    this.email,
    required this.password,
    required this.role,
    this.governorate,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

/// نموذج طلب إعادة تعيين كلمة المرور
@JsonSerializable()
class ResetPasswordRequest {
  final String phone;
  final String? email;

  const ResetPasswordRequest({
    required this.phone,
    this.email,
  });

  factory ResetPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ResetPasswordRequestToJson(this);
}

/// نموذج تأكيد إعادة تعيين كلمة المرور
@JsonSerializable()
class ConfirmResetPasswordRequest {
  final String phone;
  final String otp;
  final String newPassword;

  const ConfirmResetPasswordRequest({
    required this.phone,
    required this.otp,
    required this.newPassword,
  });

  factory ConfirmResetPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ConfirmResetPasswordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ConfirmResetPasswordRequestToJson(this);
}
