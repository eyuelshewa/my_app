import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/service.dart';
import '../models/stylist.dart';
import '../models/booking.dart';
import '../models/salon.dart';
import '../models/category.dart';
import '../models/review.dart';
import '../models/chat.dart';
import 'repository_providers.dart';

part 'salon_providers.g.dart';

@riverpod
class SalonSearchQuery extends _$SalonSearchQuery {
  @override
  String build() => '';

  void setQuery(String query) => state = query;
}

@riverpod
class CategoryFilter extends _$CategoryFilter {
  @override
  int? build() => null;

  void setCategory(int? categoryId) => state = categoryId;
}

@riverpod
Future<List<Salon>> salons(Ref ref) {
  final query = ref.watch(salonSearchQueryProvider);
  final categoryId = ref.watch(categoryFilterProvider);
  return ref.watch(salonRepositoryProvider).getSalons(query: query, categoryId: categoryId);
}

@riverpod
Future<List<Category>> categories(Ref ref) {
  return ref.watch(salonRepositoryProvider).getCategories();
}

@riverpod
Future<Salon> salonDetails(Ref ref, int salonId) {
  return ref.watch(salonRepositoryProvider).getSalonDetails(salonId);
}

@riverpod
Future<List<Service>> salonServices(Ref ref, int salonId) {
  return ref.watch(salonRepositoryProvider).getServices(salonId: salonId);
}

@riverpod
Future<List<Stylist>> salonStylists(Ref ref, int salonId) {
  return ref.watch(salonRepositoryProvider).getStylists(salonId: salonId);
}

@riverpod
Future<List<Review>> salonReviews(Ref ref, int salonId) {
  return ref.watch(salonRepositoryProvider).getSalonReviews(salonId);
}

@riverpod
Future<List<Booking>> myBookings(Ref ref) {
  return ref.watch(salonRepositoryProvider).getMyBookings();
}

@riverpod
Future<List<ChatRoom>> chatRooms(Ref ref) {
  return ref.watch(salonRepositoryProvider).getChatRooms();
}

@riverpod
Future<List<ChatMessage>> chatMessages(Ref ref, int roomId) {
  return ref.watch(salonRepositoryProvider).getChatMessages(roomId);
}
