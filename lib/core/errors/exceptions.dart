class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic data;

  const AppException({
    required this.message,
    this.code,
    this.data,
  });

  @override
  String toString() => 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

class ServerException extends AppException {
  const ServerException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class CacheException extends AppException {
  const CacheException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class NetworkException extends AppException {
  const NetworkException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class ValidationException extends AppException {
  final Map<String, List<String>>? fieldErrors;

  const ValidationException({
    required String message,
    String? code,
    this.fieldErrors,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class AuthenticationException extends AppException {
  const AuthenticationException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class AuthorizationException extends AppException {
  const AuthorizationException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class NotFoundException extends AppException {
  const NotFoundException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class TimeoutException extends AppException {
  const TimeoutException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class DatabaseException extends AppException {
  const DatabaseException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class StorageException extends AppException {
  const StorageException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class BiometricException extends AppException {
  const BiometricException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class PermissionException extends AppException {
  const PermissionException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class CameraException extends AppException {
  const CameraException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class BarcodeException extends AppException {
  const BarcodeException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class PrintingException extends AppException {
  const PrintingException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class BackupException extends AppException {
  const BackupException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class SyncException extends AppException {
  const SyncException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

// Business Logic Exceptions
class InsufficientStockException extends AppException {
  final int availableStock;
  final int requestedQuantity;

  const InsufficientStockException({
    required String message,
    required this.availableStock,
    required this.requestedQuantity,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class CreditLimitExceededException extends AppException {
  final double creditLimit;
  final double currentBalance;
  final double requestedAmount;

  const CreditLimitExceededException({
    required String message,
    required this.creditLimit,
    required this.currentBalance,
    required this.requestedAmount,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class InvalidDiscountException extends AppException {
  final double maxDiscount;
  final double requestedDiscount;

  const InvalidDiscountException({
    required String message,
    required this.maxDiscount,
    required this.requestedDiscount,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class InactiveCustomerException extends AppException {
  const InactiveCustomerException({
    required String message,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}

class DuplicateBarcodeException extends AppException {
  final String existingProductId;
  final String barcode;

  const DuplicateBarcodeException({
    required String message,
    required this.existingProductId,
    required this.barcode,
    String? code,
    dynamic data,
  }) : super(message: message, code: code, data: data);
}
