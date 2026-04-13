import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/booking/controllers/booking_controller.dart';
import 'package:qride_app/shared/widgets/booking_card.dart';
import 'package:qride_app/shared/widgets/empty_state.dart';

class BookingHistoryScreen extends ConsumerWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(myBookingsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Booking History')),
      body: bookings.when(
        data: (data) {
          if (data.isEmpty) {
            return const EmptyState(message: 'No bookings yet.');
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final booking = data[index];
              return BookingCard(
                title: booking.serviceType,
                routeText: '${booking.pickupAddress} -> ${booking.dropoffAddress}',
                status: booking.status,
                fareText: 'PHP ${booking.estimatedFare.toStringAsFixed(2)}',
              );
            },
          );
        },
        error: (error, _) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
