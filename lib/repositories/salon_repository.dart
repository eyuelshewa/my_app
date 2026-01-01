import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/service.dart';
import '../models/stylist.dart';
import '../models/booking.dart';
import '../models/profile.dart';

class SalonRepository {
  final SupabaseClient _supabase;

  SalonRepository(this._supabase);

  // Services
  Future<List<Service>> getServices() async {
    try {
      final response = await _supabase.from('services').select();
      return (response as List).map((json) => Service.fromJson(json)).toList();
    } on PostgrestException catch (e) {
      print('SalonRepository::getServices error: ${e.message}');
      rethrow;
    } catch (e) {
      print('SalonRepository::getServices unexpected error: $e');
      rethrow;
    }
  }

  // Stylists
  Future<List<Stylist>> getStylists() async {
    try {
      final response =
          await _supabase.from('stylists').select('*, profiles(*)');
      return (response as List).map((json) {
        final stylist = Stylist.fromJson(json);
        if (json['profiles'] != null) {
          return stylist.copyWith(profile: Profile.fromJson(json['profiles']));
        }
        return stylist;
      }).toList();
    } on PostgrestException catch (e) {
      print('SalonRepository::getStylists error: ${e.message}');
      rethrow;
    } catch (e) {
      print('SalonRepository::getStylists unexpected error: $e');
      rethrow;
    }
  }

  // Bookings
  Future<List<Booking>> getMyBookings() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];

    try {
      final response = await _supabase
          .from('bookings')
          .select('*, services(*), stylists(*, profiles(*))')
          .eq('customer_id', userId)
          .order('appointment_time', ascending: false);

      return (response as List).map((json) {
        return Booking.fromJson(json);
      }).toList();
    } on PostgrestException catch (e) {
      print('SalonRepository::getMyBookings error: ${e.message}');
      rethrow;
    } catch (e) {
      print('SalonRepository::getMyBookings unexpected error: $e');
      rethrow;
    }
  }

  Future<void> createBooking({
    required int stylistId,
    required int serviceId,
    required DateTime appointmentTime,
    required double totalPrice,
    String? notes,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not logged in');

    try {
      await _supabase.from('bookings').insert({
        'customer_id': userId,
        'stylist_id': stylistId,
        'service_id': serviceId,
        'appointment_time': appointmentTime.toIso8601String(),
        'total_price': totalPrice,
        'notes': notes,
        'status': 'pending',
      });
    } on PostgrestException catch (e) {
      print('SalonRepository::createBooking error: ${e.message}');
      rethrow;
    } catch (e) {
      print('SalonRepository::createBooking unexpected error: $e');
      rethrow;
    }
  }

  Future<void> cancelBooking(int bookingId) async {
    try {
      await _supabase
          .from('bookings')
          .update({'status': 'cancelled'})
          .eq('id', bookingId);
    } on PostgrestException catch (e) {
      print('SalonRepository::cancelBooking error: ${e.message}');
      rethrow;
    } catch (e) {
      print('SalonRepository::cancelBooking unexpected error: $e');
      rethrow;
    }
  }
}
