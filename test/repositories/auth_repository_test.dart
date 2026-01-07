import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:my_app/exception/exceptions.dart'
    as my_app; // Use alias to avoid conflict
import 'package:my_app/repositories/auth_repository.dart';

// Mocks
class MockSupabaseClient extends Mock implements SupabaseClient {}

class MockGoTrueClient extends Mock implements GoTrueClient {}

class MockUser extends Mock implements User {}

class MockAuthResponse extends Mock implements AuthResponse {}
// AuthException is part of supabase_flutter, so we don't mock it explicitly.

void main() {
  group('AuthRepository Tests', () {
    late MockSupabaseClient mockSupabaseClient;
    late MockGoTrueClient mockGoTrueClient;
    late AuthRepository authRepository;

    setUp(() {
      mockSupabaseClient = MockSupabaseClient();
      mockGoTrueClient = MockGoTrueClient();
      when(() => mockSupabaseClient.auth).thenReturn(mockGoTrueClient);
      authRepository = AuthRepository(mockSupabaseClient);

      // Register fallbacks for complex objects
      registerFallbackValue(AuthResponse(session: null, user: null));
      registerFallbackValue(AuthChangeEvent.initialSession); // Corrected
      registerFallbackValue(
        my_app.AuthException('message'),
      ); // Use aliased AuthException
    });

    test('currentUser returns current user from Supabase', () {
      final mockUser = MockUser();
      when(() => mockGoTrueClient.currentUser).thenReturn(mockUser);
      expect(authRepository.currentUser, mockUser);
    });

    test('authStateChanges returns stream of auth state changes', () {
      final authState = AuthState(AuthChangeEvent.signedIn, null);
      final stream = Stream.fromIterable([authState]);
      when(() => mockGoTrueClient.onAuthStateChange).thenAnswer((_) => stream);
      expect(
        authRepository.authStateChanges,
        emits(
          isA<AuthState>()
              .having((a) => a.event, 'event', AuthChangeEvent.signedIn)
              .having((a) => a.session, 'session', isNull),
        ),
      );
    });

    group('signUp', () {
      test(
        'calls Supabase signUp and returns AuthResponse on success',
        () async {
          final mockAuthResponse = MockAuthResponse();
          when(
            () => mockGoTrueClient.signUp(
              email: any(named: 'email'),
              password: any(named: 'password'),
              data: any(named: 'data'),
            ),
          ).thenAnswer((_) async => mockAuthResponse);

          final response = await authRepository.signUp(
            email: 'test@example.com',
            password: 'password123',
            fullName: 'Test User',
          );

          expect(response, mockAuthResponse);
          verify(
            () => mockGoTrueClient.signUp(
              email: 'test@example.com',
              password: 'password123',
              data: {'full_name': 'Test User'},
            ),
          ).called(1);
        },
      );

      test('throws my_app.AuthException on Supabase AuthException', () async {
        // Corrected
        when(
          () => mockGoTrueClient.signUp(
            email: any(named: 'email'),
            password: any(named: 'password'),
            data: any(named: 'data'),
          ),
        ).thenThrow(
          supabase.AuthException('Signup failed', statusCode: '400'),
        ); // Use supabase.AuthException

        expect(
          () => authRepository.signUp(
            email: 'test@example.com',
            password: 'password123',
            fullName: 'Test User',
          ),
          throwsA(
            isA<my_app.AuthException>().having(
              (e) => e.message,
              'message',
              contains('Signup failed'),
            ),
          ), // Use aliased AuthException
        );
      });

      test(
        'throws my_app.AuthException on other exceptions during signup',
        () async {
          // Corrected
          when(
            () => mockGoTrueClient.signUp(
              email: any(named: 'email'),
              password: any(named: 'password'),
              data: any(named: 'data'),
            ),
          ).thenThrow(Exception('Network error'));

          expect(
            () => authRepository.signUp(
              email: 'test@example.com',
              password: 'password123',
              fullName: 'Test User',
            ),
            throwsA(
              isA<my_app.AuthException>().having(
                (e) => e.message,
                'message',
                'An unexpected error occurred during sign up.',
              ),
            ), // Use aliased AuthException
          );
        },
      );
    });

    group('signIn', () {
      test(
        'calls Supabase signInWithPassword and returns AuthResponse on success',
        () async {
          final mockAuthResponse = MockAuthResponse();
          when(
            () => mockGoTrueClient.signInWithPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            ),
          ).thenAnswer((_) async => mockAuthResponse);

          final response = await authRepository.signIn(
            email: 'test@example.com',
            password: 'password123',
          );

          expect(response, mockAuthResponse);
          verify(
            () => mockGoTrueClient.signInWithPassword(
              email: 'test@example.com',
              password: 'password123',
            ),
          ).called(1);
        },
      );

      test(
        'throws my_app.AuthException on Supabase AuthException during signin',
        () async {
          // Corrected
          when(
            () => mockGoTrueClient.signInWithPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            ),
          ).thenThrow(
            supabase.AuthException('Invalid credentials', statusCode: '401'),
          ); // Use supabase.AuthException

          expect(
            () => authRepository.signIn(
              email: 'test@example.com',
              password: 'password123',
            ),
            throwsA(
              isA<my_app.AuthException>().having(
                (e) => e.message,
                'message',
                contains('Invalid credentials'),
              ),
            ), // Use aliased AuthException
          );
        },
      );

      test(
        'throws my_app.AuthException on other exceptions during signin',
        () async {
          // Corrected
          when(
            () => mockGoTrueClient.signInWithPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            ),
          ).thenThrow(Exception('Timeout'));

          expect(
            () => authRepository.signIn(
              email: 'test@example.com',
              password: 'password123',
            ),
            throwsA(
              isA<my_app.AuthException>().having(
                (e) => e.message,
                'message',
                'An unexpected error occurred during sign in.',
              ),
            ), // Use aliased AuthException
          );
        },
      );
    });

    group('signOut', () {
      test('calls Supabase signOut on success', () async {
        when(() => mockGoTrueClient.signOut()).thenAnswer((_) async => {});

        await authRepository.signOut();

        verify(() => mockGoTrueClient.signOut()).called(1);
      });

      test(
        'throws my_app.AuthException on Supabase AuthException during signout',
        () async {
          // Corrected
          when(() => mockGoTrueClient.signOut()).thenThrow(
            supabase.AuthException('Sign out failed', statusCode: '500'),
          ); // Use supabase.AuthException

          expect(
            () => authRepository.signOut(),
            throwsA(
              isA<my_app.AuthException>().having(
                (e) => e.message,
                'message',
                contains('Sign out failed'),
              ),
            ), // Use aliased AuthException
          );
        },
      );

      test(
        'throws my_app.AuthException on other exceptions during signout',
        () async {
          // Corrected
          when(
            () => mockGoTrueClient.signOut(),
          ).thenThrow(Exception('Network issue'));

          expect(
            () => authRepository.signOut(),
            throwsA(
              isA<my_app.AuthException>().having(
                (e) => e.message,
                'message',
                'An unexpected error occurred during sign out.',
              ),
            ), // Use aliased AuthException
          );
        },
      );
    });
  });
}
