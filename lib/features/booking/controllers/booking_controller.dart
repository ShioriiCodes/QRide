import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/core/services/supabase_service.dart';
import 'package:qride_app/core/utils/fare_estimator.dart';
import 'package:qride_app/data/models/booking_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final bookingControllerProvider = Provider<BookingController>((ref) {
  return BookingController();
});

final myBookingsProvider = StreamProvider.autoDispose<List<BookingModel>>((ref) {
  if (!SupabaseService.isInitialized) {
    return Stream.value(const []);
  }
  final user = SupabaseService.client.auth.currentUser;
  if (user == null) {
    return Stream.value(const []);
  }
  return SupabaseService.client
      .from('bookings')
      .stream(primaryKey: ['id'])
      .eq('customer_id', user.id)
      .order('created_at')
      .map((rows) => rows.map(BookingModel.fromJson).toList().reversed.toList());
});

class BookingController {
  SupabaseClient get _client => SupabaseService.client;

  Future<void> createBooking({
    required String serviceType,
    required String pickupAddress,
    required String dropoffAddress,
    required double distanceKm,
  }) async {
    if (!SupabaseService.isInitialized) {
      throw Exception('Supabase is not configured.');
    }
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('Please login first.');
    }
    final fare = FareEstimator.estimateFare(serviceType: serviceType, distanceKm: distanceKm);
    await _client.from('bookings').insert({
      'customer_id': user.id,
      'booking_type': serviceType == 'ride' ? 'ride' : 'delivery',
      'service_type': serviceType,
      'pickup_address': pickupAddress,
      'dropoff_address': dropoffAddress,
      'pickup_lat': 9.748,
      'pickup_lng': 118.731,
      'dropoff_lat': 9.741,
      'dropoff_lng': 118.747,
      'estimated_fare': fare,
      'estimated_distance_km': distanceKm,
      'status': 'pending',
    });
  }

  Future<bool> acceptBookingAtomically({required String bookingId, required String driverId}) async {
    if (!SupabaseService.isInitialized) {
      return false;
    }
    final result = await _client.rpc('accept_booking_if_pending', params: {
      'booking_id_input': bookingId,
      'driver_id_input': driverId,
    });
    return (result as bool?) ?? false;
  }
}
