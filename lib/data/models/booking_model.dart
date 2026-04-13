class BookingModel {
  const BookingModel({
    required this.id,
    required this.customerId,
    required this.bookingType,
    required this.serviceType,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.estimatedFare,
    required this.status,
    this.driverId,
  });

  final String id;
  final String customerId;
  final String bookingType;
  final String serviceType;
  final String pickupAddress;
  final String dropoffAddress;
  final double estimatedFare;
  final String status;
  final String? driverId;

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      customerId: json['customer_id'] as String,
      bookingType: json['booking_type'] as String,
      serviceType: json['service_type'] as String,
      pickupAddress: json['pickup_address'] as String,
      dropoffAddress: json['dropoff_address'] as String,
      estimatedFare: (json['estimated_fare'] as num).toDouble(),
      status: json['status'] as String,
      driverId: json['driver_id'] as String?,
    );
  }
}
