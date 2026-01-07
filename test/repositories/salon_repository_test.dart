import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_app/exception/exceptions.dart';
import 'package:my_app/repositories/salon_repository.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/category.dart';

// Mocks and Fakes
class MockSupabaseClient extends Mock implements SupabaseClient {}

class MockGoTrueClient extends Mock implements GoTrueClient {}

class MockUser extends Mock implements User {}

class FakeSupabaseQueryBuilder extends Fake implements SupabaseQueryBuilder {
  final Map<String, dynamic> _responses;
  FakeSupabaseQueryBuilder(this._responses);

  @override
  PostgrestFilterBuilder<List<Map<String, dynamic>>> select([String? columns]) {
    return FakePostgrestFilterBuilder<List<Map<String, dynamic>>>(
      _responses['select'] ?? [],
    );
  }
}

class FakePostgrestFilterBuilder<T> extends Fake
    implements PostgrestFilterBuilder<T> {
  final T _value;
  FakePostgrestFilterBuilder(this._value);

  @override
  Future<R> then<R>(FutureOr<R> Function(T) onValue, {Function? onError}) {
    return Future.value(onValue(_value));
  }

  @override
  PostgrestFilterBuilder<T> eq(String column, Object? value) => this;
  @override
  PostgrestFilterBuilder<T> ilike(String column, String pattern) => this;
  @override
  PostgrestFilterBuilder<T> filter(
    String column,
    String operator,
    Object? value,
  ) => this;
  @override
  PostgrestFilterBuilder<T> order(
    String column, {
    bool ascending = true,
    bool nullsFirst = false,
    String? referencedTable,
  }) => this;

  @override
  PostgrestTransformBuilder<Map<String, dynamic>> single() {
    if (_value is List && (_value as List).isNotEmpty) {
      return FakePostgrestTransformBuilder<Map<String, dynamic>>(
        (_value as List).first,
      );
    }
    return FakePostgrestTransformBuilder<Map<String, dynamic>>(
      _value as Map<String, dynamic>,
    );
  }
}

class FakePostgrestTransformBuilder<T> extends Fake
    implements PostgrestTransformBuilder<T> {
  final T _value;
  FakePostgrestTransformBuilder(this._value);

  @override
  Future<R> then<R>(FutureOr<R> Function(T) onValue, {Function? onError}) {
    return Future.value(onValue(_value));
  }
}

void main() {
  group('SalonRepository Tests', () {
    late MockSupabaseClient mockSupabaseClient;
    late MockGoTrueClient mockGoTrueClient;
    late SalonRepository salonRepository;

    setUp(() {
      mockSupabaseClient = MockSupabaseClient();
      mockGoTrueClient = MockGoTrueClient();
      when(() => mockSupabaseClient.auth).thenReturn(mockGoTrueClient);
      salonRepository = SalonRepository(mockSupabaseClient);
    });

    // --- getSalons Tests ---
    group('getSalons', () {
      test('returns a list of salons when successful', () async {
        final mockResponse = [
          {'id': 1, 'name': 'Salon A'},
          {'id': 2, 'name': 'Salon B'},
        ];

        when(
          () => mockSupabaseClient.from('salons'),
        ).thenAnswer((_) => FakeSupabaseQueryBuilder({'select': mockResponse}));

        final salons = await salonRepository.getSalons();
        expect(salons, isA<List<Salon>>());
        expect(salons.length, 2);
        expect(salons[0].name, 'Salon A');
      });

      test('filters by query when query is provided', () async {
        final mockResponse = [
          {'id': 1, 'name': 'Salon A'},
        ];

        when(
          () => mockSupabaseClient.from('salons'),
        ).thenAnswer((_) => FakeSupabaseQueryBuilder({'select': mockResponse}));

        final salons = await salonRepository.getSalons(query: 'Salon A');
        expect(salons.length, 1);
        expect(salons[0].name, 'Salon A');
      });

      test('filters by categoryId when categoryId is provided', () async {
        final mockSalonIdsResponse = [
          {'salon_id': 1},
        ];
        final mockSalonsResponse = [
          {'id': 1, 'name': 'Salon A'},
        ];

        when(() => mockSupabaseClient.from('services')).thenAnswer(
          (_) => FakeSupabaseQueryBuilder({'select': mockSalonIdsResponse}),
        );
        when(() => mockSupabaseClient.from('salons')).thenAnswer(
          (_) => FakeSupabaseQueryBuilder({'select': mockSalonsResponse}),
        );

        final salons = await salonRepository.getSalons(categoryId: 1);
        expect(salons.length, 1);
        expect(salons[0].name, 'Salon A');
      });

      test('throws SalonRepositoryException on PostgrestException', () async {
        when(
          () => mockSupabaseClient.from(any()),
        ).thenThrow(const PostgrestException(message: 'Error fetching salons'));

        expect(
          () => salonRepository.getSalons(),
          throwsA(
            isA<SalonRepositoryException>().having(
              (e) => e.message,
              'message',
              contains('Error fetching salons'),
            ),
          ),
        );
      });

      test('throws SalonRepositoryException on other exceptions', () async {
        when(
          () => mockSupabaseClient.from(any()),
        ).thenThrow(Exception('Network error'));

        expect(
          () => salonRepository.getSalons(),
          throwsA(
            isA<SalonRepositoryException>().having(
              (e) => e.message,
              'message',
              'An unexpected error occurred while getting salons.',
            ),
          ),
        );
      });
    });

    // --- getSalonDetails Tests ---
    group('getSalonDetails', () {
      test('returns a single salon when successful', () async {
        final mockResponse = [
          {'id': 1, 'name': 'Test Salon'},
        ];

        when(
          () => mockSupabaseClient.from('salons'),
        ).thenAnswer((_) => FakeSupabaseQueryBuilder({'select': mockResponse}));

        final salon = await salonRepository.getSalonDetails(1);
        expect(salon, isA<Salon>());
        expect(salon.id, 1);
        expect(salon.name, 'Test Salon');
      });

      test('throws SalonRepositoryException on PostgrestException', () async {
        when(
          () => mockSupabaseClient.from('salons'),
        ).thenThrow(const PostgrestException(message: 'Salon not found'));

        expect(
          () => salonRepository.getSalonDetails(1),
          throwsA(
            isA<SalonRepositoryException>().having(
              (e) => e.message,
              'message',
              contains('Salon not found'),
            ),
          ),
        );
      });

      test('throws SalonRepositoryException on other exceptions', () async {
        when(
          () => mockSupabaseClient.from('salons'),
        ).thenThrow(Exception('Network error'));

        expect(
          () => salonRepository.getSalonDetails(1),
          throwsA(
            isA<SalonRepositoryException>().having(
              (e) => e.message,
              'message',
              'An unexpected error occurred while getting salon details.',
            ),
          ),
        );
      });
    });

    // --- getCategories Tests ---
    group('getCategories', () {
      test('returns a list of categories when successful', () async {
        final mockResponse = [
          {'id': 1, 'name': 'Category A'},
          {'id': 2, 'name': 'Category B'},
        ];

        when(
          () => mockSupabaseClient.from('categories'),
        ).thenAnswer((_) => FakeSupabaseQueryBuilder({'select': mockResponse}));

        final categories = await salonRepository.getCategories();
        expect(categories, isA<List<Category>>());
        expect(categories.length, 2);
        expect(categories[0].name, 'Category A');
      });

      test('throws SalonRepositoryException on PostgrestException', () async {
        when(() => mockSupabaseClient.from('categories')).thenThrow(
          const PostgrestException(message: 'Error fetching categories'),
        );

        expect(
          () => salonRepository.getCategories(),
          throwsA(
            isA<SalonRepositoryException>().having(
              (e) => e.message,
              'message',
              contains('Error fetching categories'),
            ),
          ),
        );
      });

      test('throws SalonRepositoryException on other exceptions', () async {
        when(
          () => mockSupabaseClient.from('categories'),
        ).thenThrow(Exception('Network error'));

        expect(
          () => salonRepository.getCategories(),
          throwsA(
            isA<SalonRepositoryException>().having(
              (e) => e.message,
              'message',
              'An unexpected error occurred while getting categories.',
            ),
          ),
        );
      });
    });
  });
}
