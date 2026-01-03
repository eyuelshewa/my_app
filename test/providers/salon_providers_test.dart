import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/providers/repository_providers.dart';
import 'package:riverpod/riverpod.dart';
import 'package:my_app/providers/salon_providers.dart';
import 'package:my_app/repositories/salon_repository.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/models/category.dart';
import 'package:my_app/models/service.dart';
import 'package:my_app/models/stylist.dart';
import 'package:my_app/models/review.dart';
import 'package:my_app/models/booking.dart';
import 'package:my_app/models/chat.dart';

// Mocks
class MockSalonRepository extends Mock implements SalonRepository {}

void main() {
  group('Salon Providers Tests', () {
    late MockSalonRepository mockSalonRepository;
    late ProviderContainer container;

    setUp(() {
      mockSalonRepository = MockSalonRepository();
      container = ProviderContainer(
        overrides: [
          salonRepositoryProvider.overrideWithValue(mockSalonRepository),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    // Test SalonSearchQuery Notifier
    test('SalonSearchQuery can set query', () {
      final notifier = container.read(salonSearchQueryProvider.notifier);
      expect(container.read(salonSearchQueryProvider), '');
      notifier.setQuery('new query');
      expect(container.read(salonSearchQueryProvider), 'new query');
    });

    // Test CategoryFilter Notifier
    test('CategoryFilter can set category', () {
      final notifier = container.read(categoryFilterProvider.notifier);
      expect(container.read(categoryFilterProvider), isNull);
      notifier.setCategory(1);
      expect(container.read(categoryFilterProvider), 1);
      notifier.setCategory(null);
      expect(container.read(categoryFilterProvider), isNull);
    });

    // Test salonsProvider
    test('salonsProvider fetches salons with query and category', () async {
      final expectedSalons = [
        Salon(id: 1, name: 'Salon A'),
        Salon(id: 2, name: 'Salon B'),
      ];
      when(
        () => mockSalonRepository.getSalons(
          query: any(named: 'query'),
          categoryId: any(named: 'categoryId'),
        ),
      ).thenAnswer((_) async => expectedSalons);

      container.read(salonSearchQueryProvider.notifier).setQuery('test');
      container.read(categoryFilterProvider.notifier).setCategory(1);

      final salons = await container.read(salonsProvider.future);

      expect(salons, expectedSalons);
      verify(
        () => mockSalonRepository.getSalons(query: 'test', categoryId: 1),
      ).called(1);
    });

    // Test categoriesProvider
    test('categoriesProvider fetches categories', () async {
      final expectedCategories = [
        Category(id: 1, name: 'Category 1'),
        Category(id: 2, name: 'Category 2'),
      ];
      when(
        () => mockSalonRepository.getCategories(),
      ).thenAnswer((_) async => expectedCategories);

      final categories = await container.read(categoriesProvider.future);

      expect(categories, expectedCategories);
      verify(() => mockSalonRepository.getCategories()).called(1);
    });

    // Test salonDetailsProvider
    test('salonDetailsProvider fetches salon details', () async {
      final expectedSalon = Salon(id: 1, name: 'Detail Salon');
      when(
        () => mockSalonRepository.getSalonDetails(1),
      ).thenAnswer((_) async => expectedSalon);

      final salon = await container.read(salonDetailsProvider(1).future);

      expect(salon, expectedSalon);
      verify(() => mockSalonRepository.getSalonDetails(1)).called(1);
    });

    // Test salonServicesProvider
    test('salonServicesProvider fetches salon services', () async {
      final expectedServices = [
        Service(id: 1, name: 'Service 1', price: 10.0, durationMinutes: 30),
      ];
      when(
        () => mockSalonRepository.getServices(salonId: 1),
      ).thenAnswer((_) async => expectedServices);

      final services = await container.read(salonServicesProvider(1).future);

      expect(services, expectedServices);
      verify(() => mockSalonRepository.getServices(salonId: 1)).called(1);
    });

    // Test salonStylistsProvider
    test('salonStylistsProvider fetches salon stylists', () async {
      final expectedStylists = [Stylist(id: 1, profileId: 'p1')];
      when(
        () => mockSalonRepository.getStylists(salonId: 1),
      ).thenAnswer((_) async => expectedStylists);

      final stylists = await container.read(salonStylistsProvider(1).future);

      expect(stylists, expectedStylists);
      verify(() => mockSalonRepository.getStylists(salonId: 1)).called(1);
    });

    // Test salonReviewsProvider
    test('salonReviewsProvider fetches salon reviews', () async {
      final expectedReviews = [
        Review(id: 1, bookingId: 1, customerId: 'c1', salonId: 1, rating: 5),
      ];
      when(
        () => mockSalonRepository.getSalonReviews(1),
      ).thenAnswer((_) async => expectedReviews);

      final reviews = await container.read(salonReviewsProvider(1).future);

      expect(reviews, expectedReviews);
      verify(() => mockSalonRepository.getSalonReviews(1)).called(1);
    });

    // Test myBookingsProvider
    test('myBookingsProvider fetches my bookings', () async {
      final expectedBookings = [
        Booking(
          id: 1,
          customerId: 'c1',
          salonId: 1,
          appointmentTime: DateTime.now(),
          totalPrice: 50.0,
        ),
      ];
      when(
        () => mockSalonRepository.getMyBookings(),
      ).thenAnswer((_) async => expectedBookings);

      final bookings = await container.read(myBookingsProvider.future);

      expect(bookings, expectedBookings);
      verify(() => mockSalonRepository.getMyBookings()).called(1);
    });

    // Test chatRoomsProvider
    test('chatRoomsProvider fetches chat rooms', () async {
      final expectedChatRooms = [ChatRoom(id: 1, customerId: 'c1', salonId: 1)];
      when(
        () => mockSalonRepository.getChatRooms(),
      ).thenAnswer((_) async => expectedChatRooms);

      final chatRooms = await container.read(chatRoomsProvider.future);

      expect(chatRooms, expectedChatRooms);
      verify(() => mockSalonRepository.getChatRooms()).called(1);
    });

    // Test chatMessagesProvider
    test('chatMessagesProvider fetches chat messages for a room', () async {
      final expectedMessages = [
        ChatMessage(id: 1, roomId: 1, senderId: 'c1', content: 'Hello'),
      ];
      when(
        () => mockSalonRepository.getChatMessages(1),
      ).thenAnswer((_) async => expectedMessages);

      final messages = await container.read(chatMessagesProvider(1).future);

      expect(messages, expectedMessages);
      verify(() => mockSalonRepository.getChatMessages(1)).called(1);
    });
  });
}
