import 'package:equatable/equatable.dart';

/// Base failure class using Equatable for value equality
abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Failure for server errors
class ServerFailure extends Failure {
  const ServerFailure(String message, {String? code}) : super(message, code: code);
}

/// Failure for network errors
class NetworkFailure extends Failure {
  const NetworkFailure(String message, {String? code}) : super(message, code: code);
}

/// Failure for authentication errors
class AuthenticationFailure extends Failure {
  const AuthenticationFailure(String message, {String? code}) : super(message, code: code);
}

/// Failure for validation errors
class ValidationFailure extends Failure {
  final Map<String, dynamic>? validationErrors;
  
  const ValidationFailure(
    String message, {
    String? code,
    this.validationErrors,
  }) : super(message, code: code);

  @override
  List<Object?> get props => [message, code, validationErrors];
}

/// Failure for cache/storage errors
class CacheFailure extends Failure {
  const CacheFailure(String message, {String? code}) : super(message, code: code);
}

/// Failure for not found errors
class NotFoundFailure extends Failure {
  const NotFoundFailure(String message, {String? code}) : super(message, code: code);
}

/// Failure for forbidden access
class ForbiddenFailure extends Failure {
  const ForbiddenFailure(String message, {String? code}) : super(message, code: code);
}

/// Failure for timeout errors
class TimeoutFailure extends Failure {
  const TimeoutFailure(String message, {String? code}) : super(message, code: code);
}

/// Generic/unknown failure
class UnknownFailure extends Failure {
  const UnknownFailure(String message, {String? code}) : super(message, code: code);
}