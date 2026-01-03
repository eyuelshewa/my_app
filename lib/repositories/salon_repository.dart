import 'package:supabase_flutter/supabase_flutter.dart';
import '../exceptions.dart';
import '../models/service.dart';
import '../models/stylist.dart';
import '../models/booking.dart';
import '../models/profile.dart';
import '../models/salon.dart';
import '../models/category.dart';
import '../models/review.dart';
import '../models/chat.dart';
import '../models/booking_service.dart';

class SalonRepository {
  final SupabaseClient _supabase;

  SalonRepository(this._supabase);

  // Salons
  Future<List<Salon>> getSalons({String? query, int? categoryId}) async {
    try {
      var request = _supabase.from('salons').select();
      
      if (categoryId != null) {
        // This assumes a junction table or a direct link in services
        // For simplicity, let's say we filter salons that have services in this category
        final salonIdsResponse = await _supabase
            .from('services')
            .select('salon_id')
            .eq('category_id', categoryId);
        final salonIds = (salonIdsResponse as List).map((s) => s['salon_id']).toSet().toList();
        request = request.filter('id', 'in', salonIds);
      }

      if (query != null && query.isNotEmpty) {
        request = request.ilike('name', '%$query%');
      }

      final response = await request;
      return (response as List).map((json) => Salon.fromJson(json)).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get salons: ${e.message}');
    } catch (e, stack) {
      print('DEBUG ERROR: $e');
      print('DEBUG STACK: $stack');
      throw SalonRepositoryException('An unexpected error occurred while getting salons.');
    }
  }

  Future<Salon> getSalonDetails(int salonId) async {
    try {
      final response = await _supabase.from('salons').select().eq('id', salonId).single();
      return Salon.fromJson(response);
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get salon details: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting salon details.');
    }
  }

  // Categories
  Future<List<Category>> getCategories() async {
    try {
      final response = await _supabase.from('categories').select();
      return (response as List).map((json) => Category.fromJson(json)).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get categories: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting categories.');
    }
  }

  // Services
  Future<List<Service>> getServices({int? salonId, int? categoryId}) async {
    try {
      var request = _supabase.from('services').select();
      if (salonId != null) request = request.eq('salon_id', salonId);
      if (categoryId != null) request = request.eq('category_id', categoryId);
      
      final response = await request;
      return (response as List).map((json) => Service.fromJson(json)).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get services: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting services.');
    }
  }

  // Stylists
  Future<List<Stylist>> getStylists({int? salonId}) async {
    try {
      var request = _supabase.from('stylists').select('*, profiles(*)');
      if (salonId != null) request = request.eq('salon_id', salonId);
      
      final response = await request;
      return (response as List).map((json) {
        final stylist = Stylist.fromJson(json);
        if (json['profiles'] != null) {
          return stylist.copyWith(profile: Profile.fromJson(json['profiles']));
        }
        return stylist;
      }).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get stylists: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting stylists.');
    }
  }

  // Bookings
  Future<List<Booking>> getMyBookings() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];

    try {
      final response = await _supabase
          .from('bookings')
          .select('*, salons(*), booking_services(*, services(*), stylists(*, profiles(*)))')
          .eq('customer_id', userId)
          .order('appointment_time', ascending: false);

      return (response as List).map((json) {
        final booking = Booking.fromJson(json);
        final services = (json['booking_services'] as List).map((s) => BookingService.fromJson(s)).toList();
        return booking.copyWith(services: services);
      }).toList();
    } on PostgrestException catch (e) {
      throw BookingException('Failed to get your bookings: ${e.message}');
    } catch (e) {
      throw BookingException('An unexpected error occurred while getting your bookings.');
    }
  }

  Future<void> createBooking({
    required int salonId,
    required DateTime appointmentTime,
    required double totalPrice,
    required List<Map<String, dynamic>> selectedServices, // [{service_id, stylist_id, price}]
    String? promoCode,
    String? notes,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw BookingException('User not logged in');

    try {
      // 1. Create Booking
      final bookingResponse = await _supabase.from('bookings').insert({
        'customer_id': userId,
        'salon_id': salonId,
        'appointment_time': appointmentTime.toIso8601String(),
        'total_price': totalPrice,
        'promo_code': promoCode,
        'notes': notes,
        'status': 'pending',
      }).select().single();

      final bookingId = bookingResponse['id'];

      // 2. Create Booking Services
      final servicesToInsert = selectedServices.map((s) => {
        'booking_id': bookingId,
        'service_id': s['service_id'],
        'stylist_id': s['stylist_id'],
        'price': s['price'],
      }).toList();

      await _supabase.from('booking_services').insert(servicesToInsert);

      // 3. Update Loyalty Points (example: 1 point per $10)
      final pointsEarned = (totalPrice / 10).floor();
      await _supabase.rpc('increment_loyalty_points', params: {
        'user_id': userId,
        'points_to_add': pointsEarned,
      });

    } on PostgrestException catch (e) {
      throw BookingException('Failed to create booking: ${e.message}');
    } catch (e) {
      throw BookingException('An unexpected error occurred while creating your booking.');
    }
  }

  Future<void> cancelBooking(int bookingId) async {
    try {
      await _supabase
          .from('bookings')
          .update({'status': 'cancelled'})
          .eq('id', bookingId);
    } on PostgrestException catch (e) {
      throw BookingException('Failed to cancel booking: ${e.message}');
    } catch (e) {
      throw BookingException('An unexpected error occurred while cancelling your booking.');
    }
  }

  // Reviews
  Future<List<Review>> getSalonReviews(int salonId) async {
    try {
      final response = await _supabase
          .from('reviews')
          .select('*, profiles(*)')
          .eq('salon_id', salonId)
          .order('created_at', ascending: false);
      
      return (response as List).map((json) {
        final review = Review.fromJson(json);
        if (json['profiles'] != null) {
          return review.copyWith(customer: Profile.fromJson(json['profiles']));
        }
        return review;
      }).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get salon reviews: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting salon reviews.');
    }
  }

  Future<void> submitReview({
    required int bookingId,
    required int salonId,
    required int rating,
    String? comment,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw SalonRepositoryException('User not logged in');

    try {
      await _supabase.from('reviews').insert({
        'booking_id': bookingId,
        'customer_id': userId,
        'salon_id': salonId,
        'rating': rating,
        'comment': comment,
      });
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to submit review: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while submitting your review.');
    }
  }

  // Chat
  Future<List<ChatRoom>> getChatRooms() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];

    try {
      final response = await _supabase
          .from('chat_rooms')
          .select('*, salons(*)')
          .eq('customer_id', userId);
      
      return (response as List).map((json) => ChatRoom.fromJson(json)).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get chat rooms: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting chat rooms.');
    }
  }

  Future<List<ChatMessage>> getChatMessages(int roomId) async {
    try {
      final response = await _supabase
          .from('chat_messages')
          .select()
          .eq('room_id', roomId)
          .order('created_at', ascending: true);
      
      return (response as List).map((json) => ChatMessage.fromJson(json)).toList();
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to get chat messages: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while getting chat messages.');
    }
  }

  Future<void> sendMessage(int roomId, String content, {String? imageUrl}) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw SalonRepositoryException('User not logged in');

    try {
      await _supabase.from('chat_messages').insert({
        'room_id': roomId,
        'sender_id': userId,
        'content': content,
        'image_url': imageUrl,
      });
    } on PostgrestException catch (e) {
      throw SalonRepositoryException('Failed to send message: ${e.message}');
    } catch (e) {
      throw SalonRepositoryException('An unexpected error occurred while sending your message.');
    }
  }
}
