class FareEstimator {
  static double estimateFare({required String serviceType, required double distanceKm}) {
    const baseFare = 40.0;
    final multiplier = switch (serviceType) {
      'food_delivery' => 1.1,
      'hardware_delivery' => 1.2,
      'custom_delivery' => 1.3,
      _ => 1.0,
    };
    return (baseFare + (distanceKm * 10)) * multiplier;
  }
}
