import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/exception/exceptions.dart';

void main() {
  group('AppException Tests', () {
    test('AppException can be instantiated and has a message', () {
      final exception = AppException('Test message');
      expect(exception, isA<AppException>());
      expect(exception.message, 'Test message');
      expect(exception.toString(), 'AppException: Test message');
    });

    test('AuthException can be instantiated and has a message', () {
      final exception = AuthException('Authentication failed');
      expect(exception, isA<AuthException>());
      expect(exception.message, 'Authentication failed');
    });

    // You can add more tests for other specific exception types if needed
  });
}
