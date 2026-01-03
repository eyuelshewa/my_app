import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod/riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_app/providers/supabase_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Supabase Provider Tests', () {
    setUpAll(() async {
      SharedPreferences.setMockInitialValues({});
      // Initialize Supabase for testing purposes.
      await Supabase.initialize(
        url: 'https://example.com',
        anonKey: 'dummy_key',
        debug: false,
      );
    });

    test('supabaseClientProvider returns a SupabaseClient instance', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final client = container.read(supabaseClientProvider);
      
      expect(client, isA<SupabaseClient>());
    });
  });
}