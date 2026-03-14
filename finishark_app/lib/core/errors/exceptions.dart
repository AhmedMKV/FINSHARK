
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;

  AppException(this.message, {this.code, this.details});

  @override
  String toString() => 'AppException: $message ${code != null ? '(Code: $code)' : ''}';
}

/// Exception for server errors (5xx)
class ServerException extends AppException {
  ServerException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for network/connection errors
class NetworkException extends AppException {
  NetworkException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for authentication errors (401)
class UnauthorizedException extends AppException {
  UnauthorizedException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for forbidden access (403)
class ForbiddenException extends AppException {
  ForbiddenException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for not found errors (404)
class NotFoundException extends AppException {
  NotFoundException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for validation errors (400)
class ValidationException extends AppException {
  final Map<String, dynamic>? validationErrors;
  
  ValidationException(
    String message, {
    String? code,
    dynamic details,
    this.validationErrors,
  }) : super(message, code: code, details: details);
}

/// Exception for cache/storage errors
class CacheException extends AppException {
  CacheException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for parsing/serialization errors
class ParsingException extends AppException {
  ParsingException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}

/// Exception for timeout errors
class TimeoutException extends AppException {
  TimeoutException(String message, {String? code, dynamic details})
      : super(message, code: code, details: details);
}