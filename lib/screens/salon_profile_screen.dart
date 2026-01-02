import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/salon.dart';
import '../providers/salon_providers.dart';
import 'service_selection_screen.dart';

class SalonProfileScreen extends ConsumerWidget {
  final Salon salon;

  const SalonProfileScreen({super.key, required this.salon});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final servicesAsync = ref.watch(salonServicesProvider(salon.id));
    final reviewsAsync = ref.watch(salonReviewsProvider(salon.id));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(salon.name),
              background: salon.imageUrl != null
                  ? Image.network(salon.imageUrl!, fit: BoxFit.cover)
                  : Container(color: Colors.grey),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'About',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          Text(
                            ' ${salon.rating.toStringAsFixed(1)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(salon.description ?? 'No description available.'),
                  if (salon.address != null) ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.red),
                        const SizedBox(width: 8),
                        Expanded(child: Text(salon.address!)),
                      ],
                    ),
                  ],
                  const SizedBox(height: 24),
                  const Text(
                    'Services',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          servicesAsync.when(
            data: (services) => SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final service = services[index];
                  return ListTile(
                    title: Text(service.name),
                    subtitle: Text('${service.durationMinutes} mins'),
                    trailing: Text('\$${service.price.toStringAsFixed(2)}'),
                  );
                },
                childCount: services.length,
              ),
            ),
            loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
            error: (err, stack) => SliverToBoxAdapter(child: Text('Error: $err')),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Reviews',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          reviewsAsync.when(
            data: (reviews) => SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final review = reviews[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: review.customer?.avatarUrl != null
                          ? NetworkImage(review.customer!.avatarUrl!)
                          : null,
                      child: review.customer?.avatarUrl == null ? const Icon(Icons.person) : null,
                    ),
                    title: Text(review.customer?.fullName ?? 'Anonymous'),
                    subtitle: Text(review.comment ?? ''),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        5,
                        (i) => Icon(
                          Icons.star,
                          size: 16,
                          color: i < review.rating ? Colors.amber : Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
                childCount: reviews.length,
              ),
            ),
            loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
            error: (err, stack) => SliverToBoxAdapter(child: Text('Error: $err')),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ServiceSelectionScreen(salon: salon),
              ),
            );
          },
          child: const Text('Book Services'),
        ),
      ),
    );
  }
}
