class AppException implements Exception {
  final String message;

  AppException(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

class AuthException extends AppException {
  AuthException(String message) : super(message);
}

class SalonRepositoryException extends AppException {
  SalonRepositoryException(String message) : super(message);
}

class BookingException extends AppException {
  BookingException(String message) : super(message);
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message);
}

class ValidationException extends AppException {
  ValidationException(String message) : super(message);
}
