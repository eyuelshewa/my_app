import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/salon.dart';
import '../models/service.dart';
import '../models/stylist.dart';
import '../providers/salon_providers.dart';
import 'booking_flow_screen.dart';

class ServiceSelectionScreen extends ConsumerStatefulWidget {
  final Salon salon;

  const ServiceSelectionScreen({super.key, required this.salon});

  @override
  ConsumerState<ServiceSelectionScreen> createState() => _ServiceSelectionScreenState();
}

class _ServiceSelectionScreenState extends ConsumerState<ServiceSelectionScreen> {
  final Set<Service> _selectedServices = {};
  final Map<int, Stylist?> _selectedStylists = {}; // serviceId -> stylist

  double get _totalPrice => _selectedServices.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    final servicesAsync = ref.watch(salonServicesProvider(widget.salon.id));
    final stylistsAsync = ref.watch(salonStylistsProvider(widget.salon.id));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Services'),
      ),
      body: servicesAsync.when(
        data: (services) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: services.length,
                itemBuilder: (context, index) {
                  final service = services[index];
                  final isSelected = _selectedServices.contains(service);

                  return Column(
                    children: [
                      CheckboxListTile(
                        title: Text(service.name),
                        subtitle: Text('${service.durationMinutes} mins - \$${service.price.toStringAsFixed(2)}'),
                        value: isSelected,
                        onChanged: (value) {
                          setState(() {
                            if (value == true) {
                              _selectedServices.add(service);
                            } else {
                              _selectedServices.remove(service);
                              _selectedStylists.remove(service.id);
                            }
                          });
                        },
                      ),
                      if (isSelected)
                        stylistsAsync.when(
                          data: (stylists) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: DropdownButtonFormField<Stylist>(
                              decoration: const InputDecoration(
                                labelText: 'Choose Stylist (Optional)',
                                border: OutlineInputBorder(),
                              ),
                              items: stylists.map((s) {
                                return DropdownMenuItem(
                                  value: s,
                                  child: Text(s.profile?.fullName ?? 'Stylist ${s.id}'),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  _selectedStylists[service.id] = value;
                                });
                              },
                              initialValue: _selectedStylists[service.id],
                            ),
                          ),
                          loading: () => const CircularProgressIndicator(),
                          error: (err, stack) => Text('Error loading stylists: $err'),
                        ),
                      const Divider(),
                    ],
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(12),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${_selectedServices.length} Services selected',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      Text(
                        'Total: \$${_totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: _selectedServices.isEmpty
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookingFlowScreen(
                                  salon: widget.salon,
                                  selectedServices: _selectedServices.toList(),
                                  selectedStylists: _selectedStylists,
                                ),
                              ),
                            );
                          },
                    child: const Text('Continue'),
                  ),
                ],
              ),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
