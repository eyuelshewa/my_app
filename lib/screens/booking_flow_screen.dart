import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/salon.dart';
import '../models/service.dart';
import '../models/stylist.dart';
import '../providers/repository_providers.dart';
import 'home_screen.dart';

class BookingFlowScreen extends ConsumerStatefulWidget {
  final Salon salon;
  final List<Service> selectedServices;
  final Map<int, Stylist?> selectedStylists;

  const BookingFlowScreen({
    super.key,
    required this.salon,
    required this.selectedServices,
    required this.selectedStylists,
  });

  @override
  ConsumerState<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends ConsumerState<BookingFlowScreen> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final _promoController = TextEditingController();
  bool _isSubmitting = false;

  double get _subtotal => widget.selectedServices.fold(0, (sum, item) => sum + item.price);
  double get _bookingFee => 2.50; // Example fixed fee
  double get _total => _subtotal + _bookingFee;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (date != null) setState(() => _selectedDate = date);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) setState(() => _selectedTime = time);
  }

  Future<void> _confirmBooking() async {
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select date and time')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final appointmentTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      final servicesData = widget.selectedServices.map((s) => {
        'service_id': s.id,
        'stylist_id': widget.selectedStylists[s.id]?.id,
        'price': s.price,
      }).toList();

      await ref.read(salonRepositoryProvider).createBooking(
        salonId: widget.salon.id,
        appointmentTime: appointmentTime,
        totalPrice: _total,
        selectedServices: servicesData,
        promoCode: _promoController.text.isNotEmpty ? _promoController.text : null,
      );

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('Booking Confirmed!'),
            content: const Text('Your appointment has been successfully scheduled.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Back to Home'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Booking')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Date & Time', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(_selectedDate == null ? 'Select Date' : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.access_time),
                    label: Text(_selectedTime == null ? 'Select Time' : _selectedTime!.format(context)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Booking Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...widget.selectedServices.map((s) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.name),
              subtitle: Text(widget.selectedStylists[s.id]?.profile?.fullName ?? 'Any stylist'),
              trailing: Text('\$${s.price.toStringAsFixed(2)}'),
            )),
            const Divider(),
            _PriceRow(label: 'Subtotal', value: _subtotal),
            _PriceRow(label: 'Booking Fee', value: _bookingFee),
            const Divider(),
            _PriceRow(label: 'Total', value: _total, isBold: true),
            const SizedBox(height: 24),
            TextField(
              controller: _promoController,
              decoration: const InputDecoration(
                labelText: 'Promo Code',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.local_offer),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
              ),
              onPressed: _isSubmitting ? null : _confirmBooking,
              child: _isSubmitting
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Pay with Chapa & Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isBold;

  const _PriceRow({required this.label, required this.value, this.isBold = false});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 18 : 16,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text('\$${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
