import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_app/models/chat.dart';
import 'package:my_app/models/salon.dart';
import 'package:my_app/providers/repository_providers.dart';
import 'package:my_app/providers/salon_providers.dart';
import 'package:my_app/providers/supabase_provider.dart';
import 'package:my_app/repositories/salon_repository.dart';
import 'package:my_app/screens/chat_screen.dart';

// Mocks
class MockSalonRepository extends Mock implements SalonRepository {}
class MockSupabaseClient extends Mock implements SupabaseClient {}
class MockGoTrueClient extends Mock implements GoTrueClient {}
class MockUser extends Mock implements User {}

void main() {
  group('ChatScreen', () {
    late MockSalonRepository mockSalonRepository;
    late MockSupabaseClient mockSupabaseClient;
    late MockGoTrueClient mockGoTrueClient;
    late MockUser mockUser;

    final testChatRoom = ChatRoom(
      id: 1,
      customerId: 'customer1',
      salonId: 101,
      salon: Salon(id: 101, name: 'Chat Salon'),
    );

    setUp(() {
      mockSalonRepository = MockSalonRepository();
      mockSupabaseClient = MockSupabaseClient();
      mockGoTrueClient = MockGoTrueClient();
      mockUser = MockUser();

      when(() => mockSupabaseClient.auth).thenReturn(mockGoTrueClient);
      when(() => mockGoTrueClient.currentUser).thenReturn(mockUser);
      when(() => mockUser.id).thenReturn('customer1'); // Simulate current user

      // Register fallback values
      registerFallbackValue(testChatRoom.id); // For roomId
      registerFallbackValue(''); // For content
      registerFallbackValue(null); // For imageUrl
    });

    Widget createChatScreen(ChatRoom room, List<ChatMessage> messages) {
      return ProviderScope(
        overrides: [
          salonRepositoryProvider.overrideWithValue(mockSalonRepository),
          supabaseClientProvider.overrideWithValue(mockSupabaseClient),
          chatMessagesProvider(room.id).overrideWith((ref) async => messages),
        ],
        child: MaterialApp(
          home: ChatScreen(room: room),
        ),
      );
    }

    testWidgets('renders app bar title correctly', (tester) async {
      await tester.pumpWidget(createChatScreen(testChatRoom, []));
      expect(find.text('Chat Salon'), findsOneWidget);
    });

    testWidgets('renders loading indicator when messages are loading', (tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          salonRepositoryProvider.overrideWithValue(mockSalonRepository),
          supabaseClientProvider.overrideWithValue(mockSupabaseClient),
          chatMessagesProvider(testChatRoom.id).overrideWith((ref) async => Future.delayed(Duration(seconds: 1), () => [])),
        ],
        child: MaterialApp(
          home: ChatScreen(room: testChatRoom),
        ),
      ));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      // Wait for the timer to complete to avoid "A Timer is still pending" error
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('renders chat messages correctly', (tester) async {
      final messages = [
        ChatMessage(id: 1, roomId: 1, senderId: 'other_user', content: 'Hello'),
        ChatMessage(id: 2, roomId: 1, senderId: 'customer1', content: 'Hi there!'),
      ];

      await tester.pumpWidget(createChatScreen(testChatRoom, messages));
      await tester.pumpAndSettle(); // Wait for FutureProvider to resolve

      expect(find.text('Hello'), findsOneWidget);
      expect(find.text('Hi there!'), findsOneWidget);

      // Verify alignment for 'me' and 'other' messages
      final hiMessageFinder = find.widgetWithText(Align, 'Hi there!');
      final helloMessageFinder = find.widgetWithText(Align, 'Hello');
      
      final hiMessage = tester.widget<Align>(hiMessageFinder);
      final helloMessage = tester.widget<Align>(helloMessageFinder);

      expect(hiMessage.alignment, Alignment.centerRight);
      expect(helloMessage.alignment, Alignment.centerLeft);
    });

    testWidgets('sends message when send button is tapped', (tester) async {
      final messages = <ChatMessage>[];

      when(() => mockSalonRepository.sendMessage(any(), any(), imageUrl: any(named: 'imageUrl')))
          .thenAnswer((_) async => Future.value());
      when(() => mockSalonRepository.getChatMessages(testChatRoom.id))
          .thenAnswer((_) async => messages); // For invalidating provider

      await tester.pumpWidget(createChatScreen(testChatRoom, messages));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Test message');
      await tester.tap(find.byIcon(Icons.send));
      await tester.pump(); // Trigger send message

      verify(() => mockSalonRepository.sendMessage(testChatRoom.id, 'Test message', imageUrl: null)).called(1);
      verify(() => mockSalonRepository.getChatMessages(testChatRoom.id)).called(1); // Verify invalidation
      expect(find.byType(TextField), findsOneWidget); // Text field should be cleared
    });

    testWidgets('shows snackbar on send message error', (tester) async {
      final messages = <ChatMessage>[];

      when(() => mockSalonRepository.sendMessage(any(), any(), imageUrl: any(named: 'imageUrl')))
          .thenThrow(Exception('Failed to send message'));
      when(() => mockSalonRepository.getChatMessages(testChatRoom.id))
          .thenAnswer((_) async => messages);

      await tester.pumpWidget(createChatScreen(testChatRoom, messages));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Test message');
      await tester.tap(find.byIcon(Icons.send));
      await tester.pump(); // Trigger send message
      await tester.pump(const Duration(seconds: 2)); // Wait for snackbar to appear

      expect(find.text('Exception: Failed to send message'), findsOneWidget);
      verify(() => mockSalonRepository.sendMessage(testChatRoom.id, 'Test message', imageUrl: null)).called(1);
    });
  });
}