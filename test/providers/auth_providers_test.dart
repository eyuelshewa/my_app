import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/providers/repository_providers.dart';
import 'package:riverpod/riverpod.dart';
import 'package:my_app/providers/auth_providers.dart';
import 'package:my_app/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Mocks
class MockAuthRepository extends Mock implements AuthRepository {}

class MockUser extends Mock implements User {}

class MockSession extends Mock implements Session {}

class MockAuthState extends Mock implements AuthState {}

void main() {
  group('Auth Providers Tests', () {
    late MockAuthRepository mockAuthRepository;

    setUp(() {
      mockAuthRepository = MockAuthRepository();
      // Register fallback values for complex types
      registerFallbackValue(
        AuthState(AuthChangeEvent.initialSession, null),
      ); // Corrected initial event
    });

    ProviderContainer createContainer({
      required AuthRepository authRepository,
      Stream<AuthState>?
      authStateChangesStream, // Optional stream for fine-grained control
    }) {
      final overrides = [
        authRepositoryProvider.overrideWithValue(authRepository),
      ];
      if (authStateChangesStream != null) {
        // This is a direct override for the StreamProvider itself.
        // It provides the Stream<AuthState> directly, not AsyncValue.
        overrides.add(
          authStateChangesProvider.overrideWith(
            (ref) => authStateChangesStream,
          ),
        );
      }
      final container = ProviderContainer(overrides: overrides);
      addTearDown(container.dispose);
      return container;
    }

    test('authStateChanges provider emits initial state', () async {
      final authState = AuthState(
        AuthChangeEvent.initialSession,
        null,
      ); // Corrected initial event
      when(
        () => mockAuthRepository.authStateChanges,
      ).thenAnswer((_) => Stream.value(authState));

      final container = createContainer(authRepository: mockAuthRepository);
      
      // Use a listener to wait for the first non-loading state
      final completer = Completer<AuthState>();
      final subscription = container.listen<AsyncValue<AuthState>>(
        authStateChangesProvider,
        (previous, next) {
          next.whenData((value) {
            if (!completer.isCompleted) {
              completer.complete(value);
            }
          });
        },
        fireImmediately: true,
      );

      final result = await completer.future;
      expect(result, authState);
      subscription.close();
    });

    test('authStateChanges provider emits new states', () async {
      final authState1 = AuthState(AuthChangeEvent.signedIn, MockSession());
      final authState2 = AuthState(AuthChangeEvent.signedOut, null);

      final controller = StreamController<AuthState>();
      when(
        () => mockAuthRepository.authStateChanges,
      ).thenAnswer((_) => controller.stream);

      final container = createContainer(authRepository: mockAuthRepository);
      
      final states = <AsyncValue<AuthState>>[];
      final subscription = container.listen<AsyncValue<AuthState>>(
        authStateChangesProvider,
        (prev, next) => states.add(next),
        fireImmediately: true,
      );

      controller.add(authState1);
      await Future.delayed(Duration.zero);
      controller.add(authState2);
      await Future.delayed(Duration.zero);

      expect(states.any((s) => s.value == authState1), isTrue);
      expect(states.any((s) => s.value == authState2), isTrue);
      
      subscription.close();
      await controller.close();
    });

    test('currentUser provider returns null initially', () async {
      when(() => mockAuthRepository.authStateChanges).thenAnswer(
        (_) => Stream.value(AuthState(AuthChangeEvent.initialSession, null)),
      );
      when(() => mockAuthRepository.currentUser).thenReturn(null);

      final container = createContainer(authRepository: mockAuthRepository);

      // Wait for authStateChanges to load using a listener
      final completer = Completer<void>();
      final subscription = container.listen<AsyncValue<AuthState>>(
        authStateChangesProvider,
        (previous, next) {
          if (next is AsyncData) {
            if (!completer.isCompleted) completer.complete();
          }
        },
        fireImmediately: true,
      );
      await completer.future;

      final user = container.read(currentUserProvider);

      expect(user, isNull);
      subscription.close();
    });

    test(
      'currentUser provider returns user from session if signed in',
      () async {
        final mockUser = MockUser();
        when(() => mockUser.id).thenReturn('test_user_id');
        when(() => mockUser.email).thenReturn('test@example.com');

        final mockSession = MockSession();
        when(() => mockSession.user).thenReturn(mockUser);

        final signedInAuthState = AuthState(
          AuthChangeEvent.signedIn,
          mockSession,
        );

        final controller = StreamController<AuthState>();
        when(() => mockAuthRepository.authStateChanges).thenAnswer((_) => controller.stream);

        final container = createContainer(authRepository: mockAuthRepository);

        // Wait for authStateChanges to load using a listener
        final completer = Completer<void>();
        final subscription = container.listen<AsyncValue<AuthState>>(
          authStateChangesProvider,
          (previous, next) {
            if (next is AsyncData) {
              if (!completer.isCompleted) completer.complete();
            }
          },
          fireImmediately: true,
        );

        controller.add(signedInAuthState);
        await completer.future;

        final user = container.read(currentUserProvider);

        expect(user, isNotNull);
        expect(user!.id, 'test_user_id');
        expect(user.email, 'test@example.com');
        
        subscription.close();
        await controller.close();
      },
    );

    test(
      'currentUser provider returns user from auth repository if not in session',
      () async {
        final mockUser = MockUser();
        when(() => mockUser.id).thenReturn('repo_user_id');
        when(() => mockUser.email).thenReturn('repo@example.com');

        final initialAuthState = AuthState(
          AuthChangeEvent.initialSession,
          null,
        );

        final controller = StreamController<AuthState>();
        when(() => mockAuthRepository.authStateChanges).thenAnswer((_) => controller.stream);
        when(() => mockAuthRepository.currentUser).thenReturn(mockUser);

        final container = createContainer(authRepository: mockAuthRepository);

        // Wait for authStateChanges to load using a listener
        final completer = Completer<void>();
        final subscription = container.listen<AsyncValue<AuthState>>(
          authStateChangesProvider,
          (previous, next) {
            if (next is AsyncData) {
              if (!completer.isCompleted) completer.complete();
            }
          },
          fireImmediately: true,
        );

        controller.add(initialAuthState);
        await completer.future;

        final user = container.read(currentUserProvider);

        expect(user, isNotNull);
        expect(user!.id, 'repo_user_id');
        expect(user.email, 'repo@example.com');
        
        subscription.close();
        await controller.close();
      },
    );
  });
}
