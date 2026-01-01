import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient _supabase;

  AuthRepository(this._supabase);

  User? get currentUser => _supabase.auth.currentUser;

  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName},
      );
      return response;
    } on AuthException catch (e) {
      print('AuthRepository::signUp error: ${e.message}');
      rethrow;
    } catch (e) {
      print('AuthRepository::signUp unexpected error: $e');
      rethrow;
    }
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } on AuthException catch (e) {
      print('AuthRepository::signIn error: ${e.message}');
      rethrow;
    } catch (e) {
      print('AuthRepository::signIn unexpected error: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } on AuthException catch (e) {
      print('AuthRepository::signOut error: ${e.message}');
      rethrow;
    } catch (e) {
      print('AuthRepository::signOut unexpected error: $e');
      rethrow;
    }
  }
}
