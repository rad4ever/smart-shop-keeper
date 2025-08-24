import 'package:equatable/equatable.dart';

/// كائن المستخدم الأساسي
class User extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final UserRole role;
  final String? branchId;
  final String? governorate;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final String? profileImageUrl;

  const User({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    required this.role,
    this.branchId,
    this.governorate,
    this.isActive = true,
    required this.createdAt,
    this.lastLoginAt,
    this.profileImageUrl,
  });

  User copyWith({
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
    return User(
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

  /// فحص الصلاحيات
  bool hasPermission(Permission permission) {
    return role.permissions.contains(permission);
  }

  /// فحص إذا كان مدير أو مالك
  bool get isManager => role == UserRole.owner || role == UserRole.manager;

  /// فحص إذا كان مالك
  bool get isOwner => role == UserRole.owner;

  /// الحصول على اسم الدور باللغة العربية
  String get roleNameArabic => role.arabicName;

  @override
  List<Object?> get props => [
        id,
        name,
        phone,
        email,
        role,
        branchId,
        governorate,
        isActive,
        createdAt,
        lastLoginAt,
        profileImageUrl,
      ];
}

/// أدوار المستخدمين
enum UserRole {
  owner('owner', 'مالك'),
  manager('manager', 'مدير'),
  cashier('cashier', 'كاشير'),
  accountant('accountant', 'محاسب'),
  inventory('inventory', 'مسؤول مخزون');

  const UserRole(this.value, this.arabicName);
  final String value;
  final String arabicName;

  /// الحصول على صلاحيات الدور
  List<Permission> get permissions {
    switch (this) {
      case UserRole.owner:
        return Permission.values; // جميع الصلاحيات
      case UserRole.manager:
        return [
          Permission.viewDashboard,
          Permission.managePOS,
          Permission.manageInventory,
          Permission.manageCustomers,
          Permission.viewReports,
          Permission.manageUsers,
          Permission.viewFinancial,
          Permission.backup,
        ];
      case UserRole.cashier:
        return [
          Permission.viewDashboard,
          Permission.managePOS,
          Permission.manageCustomers,
        ];
      case UserRole.accountant:
        return [
          Permission.viewDashboard,
          Permission.viewReports,
          Permission.viewFinancial,
          Permission.manageCustomers,
        ];
      case UserRole.inventory:
        return [
          Permission.viewDashboard,
          Permission.manageInventory,
          Permission.viewReports,
        ];
    }
  }

  static UserRole fromString(String role) {
    return UserRole.values.firstWhere(
      (r) => r.value == role,
      orElse: () => UserRole.cashier,
    );
  }
}

/// صلاحيات النظام
enum Permission {
  viewDashboard('view_dashboard', 'عرض لوحة التحكم'),
  managePOS('manage_pos', 'إدارة نقطة البيع'),
  manageInventory('manage_inventory', 'إدارة المخزون'),
  manageCustomers('manage_customers', 'إدارة العملاء'),
  viewReports('view_reports', 'عرض التقارير'),
  manageUsers('manage_users', 'إدارة المستخدمين'),
  viewFinancial('view_financial', 'عرض البيانات المالية'),
  manageSettings('manage_settings', 'إدارة الإعدادات'),
  backup('backup', 'النسخ الاحتياطي'),
  export('export', 'تصدير البيانات'),
  import('import', 'استيراد البيانات');

  const Permission(this.value, this.arabicName);
  final String value;
  final String arabicName;
}
