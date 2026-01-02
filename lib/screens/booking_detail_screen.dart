import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_app/providers/repository_providers.dart';
import '../models/booking.dart';
import '../providers/salon_providers.dart';

class BookingDetailScreen extends ConsumerWidget {
  final Booking booking;

  const BookingDetailScreen({super.key, required this.booking});

  Future<void> _cancelBooking(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Booking?'),
        content: const Text(
          'A cancellation fee of \$5.00 may apply if cancelled within 24 hours of the appointment.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await ref.read(salonRepositoryProvider).cancelBooking(booking.id);
        ref.invalidate(myBookingsProvider);
        if (!context.mounted) return;
        Navigator.pop(context);
      } catch (e) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCompleted = booking.status == 'completed';

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              booking.salon?.name ?? 'Salon',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Status: ${booking.status.toUpperCase()}',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 32),
            const Text(
              'Services',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...booking.services.map(
              (s) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(s.service?.name ?? 'Service'),
                subtitle: Text(s.stylist?.profile?.fullName ?? 'Stylist'),
                trailing: Text('\$${s.price.toStringAsFixed(2)}'),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Paid',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${booking.totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Spacer(),
            if (!isCompleted && booking.status != 'cancelled') ...[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: () {}, // Reschedule logic
                child: const Text('Reschedule'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  foregroundColor: Colors.red,
                ),
                onPressed: () => _cancelBooking(context, ref),
                child: const Text('Cancel Booking'),
              ),
            ],
            if (isCompleted)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: () {
                  // TODO: Navigate to Rating/Review screen
                },
                child: const Text('Rate & Review'),
              ),
          ],
        ),
      ),
    );
  }
}
