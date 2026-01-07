class AppException implements Exception {
  final String message;

  AppException(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

class AuthException extends AppException {
  AuthException(super.message);
}

class SalonRepositoryException extends AppException {
  SalonRepositoryException(super.message);
}

class BookingException extends AppException {
  BookingException(super.message);
}

class NetworkException extends AppException {
  NetworkException(super.message);
}

class ValidationException extends AppException {
  ValidationException(super.message);
}
