import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/service.dart';
import '../models/stylist.dart';
import '../models/booking.dart';
import 'repository_providers.dart';

part 'salon_providers.g.dart';

@riverpod
Future<List<Service>> services(Ref ref) {
  return ref.watch(salonRepositoryProvider).getServices();
}

@riverpod
Future<List<Stylist>> stylists(Ref ref) {
  return ref.watch(salonRepositoryProvider).getStylists();
}

@riverpod
Future<List<Booking>> myBookings(Ref ref) {
  return ref.watch(salonRepositoryProvider).getMyBookings();
}
