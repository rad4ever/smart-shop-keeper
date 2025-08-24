import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final String? code;
  final dynamic data;

  const Failure({
    required this.message,
    this.code,
    this.data,
  });

  @override
  List<Object?> get props => [message, code, data];
}

// General failures
class ServerFailure extends Failure {
  const ServerFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class CacheFailure extends Failure {
  const CacheFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>? fieldErrors;

  const ValidationFailure({
    required String message,
    String? code,
    this.fieldErrors,
    dynamic data,
  }) : super(message: message, code: code, data: data);

  @override
  List<Object?> get props => [message, code, data, fieldErrors];
}

class AuthenticationFailure extends Failure {
  const AuthenticationFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class AuthorizationFailure extends Failure {
  const AuthorizationFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class DatabaseFailure extends Failure {
  const DatabaseFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class StorageFailure extends Failure {
  const StorageFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class BiometricFailure extends Failure {
  const BiometricFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class PermissionFailure extends Failure {
  const PermissionFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class CameraFailure extends Failure {
  const CameraFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class BarcodeFailure extends Failure {
  const BarcodeFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class PrintingFailure extends Failure {
  const PrintingFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
  }

class BackupFailure extends Failure {
  const BackupFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class SyncFailure extends Failure {
  const SyncFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

// Business Logic Failures
class InsufficientStockFailure extends Failure {
  final int availableStock;
  final int requestedQuantity;

  const InsufficientStockFailure({
    required String message,
    required this.availableStock,
    required this.requestedQuantity,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);

  @override
  List<Object?> get props => [
        message,
        code,
        data,
        availableStock,
        requestedQuantity,
      ];
}

class CreditLimitExceededFailure extends Failure {
  final double creditLimit;
  final double currentBalance;
  final double requestedAmount;

  const CreditLimitExceededFailure({
    required String message,
    required this.creditLimit,
    required this.currentBalance,
    required this.requestedAmount,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);

  @override
  List<Object?> get props => [
        message,
        code,
        data,
        creditLimit,
        currentBalance,
        requestedAmount,
      ];
}

class InvalidDiscountFailure extends Failure {
  final double maxDiscount;
  final double requestedDiscount;

  const InvalidDiscountFailure({
    required String message,
    required this.maxDiscount,
    required this.requestedDiscount,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);

  @override
  List<Object?> get props => [
        message,
        code,
        data,
        maxDiscount,
        requestedDiscount,
      ];
}

class InactiveCustomerFailure extends Failure {
  const InactiveCustomerFailure({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class DuplicateBarcodeFailure extends Failure {
  final String existingProductId;
  final String barcode;

  const DuplicateBarcodeFailure({
    required String message,
    required this.existingProductId,
    required this.barcode,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);

  @override
  List<Object?> get props => [
        message,
        code,
        data,
        existingProductId,
        barcode,
      ];
}
