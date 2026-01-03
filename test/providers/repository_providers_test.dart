import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/providers/supabase_provider.dart';
import 'package:riverpod/riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_app/providers/repository_providers.dart';
import 'package:my_app/repositories/auth_repository.dart';
import 'package:my_app/repositories/salon_repository.dart';

// Mocks
class MockSupabaseClient extends Mock implements SupabaseClient {}

void main() {
  group('Repository Providers Tests', () {
    late MockSupabaseClient mockSupabaseClient;
    late ProviderContainer container;

    setUp(() {
      mockSupabaseClient = MockSupabaseClient();
      container = ProviderContainer(
        overrides: [
          supabaseClientProvider.overrideWithValue(mockSupabaseClient),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('authRepositoryProvider provides an AuthRepository instance', () {
      final authRepository = container.read(authRepositoryProvider);
      expect(authRepository, isA<AuthRepository>());
    });

    test('salonRepositoryProvider provides a SalonRepository instance', () {
      final salonRepository = container.read(salonRepositoryProvider);
      expect(salonRepository, isA<SalonRepository>());
    });
  });
}
