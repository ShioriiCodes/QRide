import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/core/utils/fare_estimator.dart';
import 'package:qride_app/features/booking/controllers/booking_controller.dart';
import 'package:qride_app/features/booking/widgets/searching_driver_sheet.dart';
import 'package:qride_app/shared/widgets/app_bottom_sheet.dart';
import 'package:qride_app/shared/widgets/app_button.dart';
import 'package:qride_app/shared/widgets/app_card.dart';
import 'package:qride_app/shared/widgets/app_text_field.dart';

class BookingScreen extends ConsumerStatefulWidget {
  const BookingScreen({super.key});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  final pickupController = TextEditingController();
  final dropoffController = TextEditingController();
  String serviceType = 'ride';
  double distanceKm = 3.2;
  bool isSaving = false;
  int currentStep = 1;

  @override
  void initState() {
    super.initState();
    pickupController.addListener(_recomputeStep);
    dropoffController.addListener(_recomputeStep);
  }

  @override
  void dispose() {
    pickupController.removeListener(_recomputeStep);
    dropoffController.removeListener(_recomputeStep);
    pickupController.dispose();
    dropoffController.dispose();
    super.dispose();
  }

  void _recomputeStep() {
    final hasPickup = pickupController.text.trim().isNotEmpty;
    final hasDropoff = dropoffController.text.trim().isNotEmpty;
    final nextStep = hasPickup && hasDropoff ? 2 : 1;
    if (nextStep != currentStep && mounted) {
      setState(() => currentStep = nextStep);
    }
  }

  String get _serviceLabel {
    return switch (serviceType) {
      'food_delivery' => 'Food Delivery',
      'hardware_delivery' => 'Hardware Delivery',
      'custom_delivery' => 'Custom Delivery',
      _ => 'Ride',
    };
  }

  String get _etaLabel {
    final baseMinutes = (distanceKm / 0.45).round();
    return '${baseMinutes.clamp(6, 55)}-${(baseMinutes + 5).clamp(10, 60)} mins';
  }

  double get _fareEstimate =>
      FareEstimator.estimateFare(serviceType: serviceType, distanceKm: distanceKm);

  Future<bool> _showReviewSheet() async {
    final confirm = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => AppBottomSheet(
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Theme.of(context).dividerColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Review Booking',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 12),
                _SummaryTile(label: 'Service', value: _serviceLabel, icon: Icons.taxi_alert_outlined),
                _SummaryTile(
                  label: 'Pickup',
                  value: pickupController.text.trim(),
                  icon: Icons.location_on_outlined,
                ),
                _SummaryTile(
                  label: 'Drop-off',
                  value: dropoffController.text.trim(),
                  icon: Icons.flag_outlined,
                ),
                _SummaryTile(
                  label: 'Estimated Fare',
                  value: 'PHP ${_fareEstimate.toStringAsFixed(2)}',
                  icon: Icons.payments_outlined,
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    label: 'Confirm & Find Driver',
                    icon: Icons.check_circle_outline_rounded,
                    variant: AppButtonVariant.success,
                    onPressed: () => Navigator.pop(context, true),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    return confirm ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a Driver')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _StepHeader(currentStep: currentStep),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Trip Details',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: serviceType,
                    decoration: const InputDecoration(labelText: 'Service Type'),
                    items: const [
                      DropdownMenuItem(value: 'ride', child: Text('Ride')),
                      DropdownMenuItem(value: 'food_delivery', child: Text('Food Delivery')),
                      DropdownMenuItem(value: 'hardware_delivery', child: Text('Hardware Delivery')),
                      DropdownMenuItem(value: 'custom_delivery', child: Text('Custom Delivery')),
                    ],
                    onChanged: (value) => setState(() => serviceType = value ?? 'ride'),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: pickupController,
                    hintText: 'Pickup Address',
                    prefixIcon: Icons.location_on_outlined,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: dropoffController,
                    hintText: 'Drop-off Address',
                    prefixIcon: Icons.flag_outlined,
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Estimated distance: ${distanceKm.toStringAsFixed(1)} km',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  Slider(
                    value: distanceKm,
                    min: 1,
                    max: 20,
                    divisions: 19,
                    label: '${distanceKm.toStringAsFixed(1)} km',
                    onChanged: (value) => setState(() => distanceKm = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _MetricCard(
                          icon: Icons.route_outlined,
                          label: 'Route',
                          value: '${distanceKm.toStringAsFixed(1)} km',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetricCard(
                          icon: Icons.schedule_outlined,
                          label: 'ETA',
                          value: _etaLabel,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetricCard(
                          icon: Icons.payments_outlined,
                          label: 'Fare',
                          value: 'PHP ${_fareEstimate.toStringAsFixed(0)}',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Chip(
                      avatar: Icon(
                        Icons.local_offer_outlined,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      side: BorderSide.none,
                      labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                      backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.14),
                      label: Text('Service: $_serviceLabel'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        FocusScope.of(context).unfocus();
                        final pickup = pickupController.text.trim();
                        final dropoff = dropoffController.text.trim();
                        if (pickup.isEmpty || dropoff.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please fill in pickup and drop-off first.')),
                          );
                          return;
                        }

                        final confirmed = await _showReviewSheet();
                        if (!confirmed || !mounted) return;
                        setState(() {
                          isSaving = true;
                          currentStep = 3;
                        });
                        await ref.read(bookingControllerProvider).createBooking(
                              serviceType: serviceType,
                              pickupAddress: pickup,
                              dropoffAddress: dropoff,
                              distanceKm: distanceKm,
                            );

                        if (!context.mounted) return;
                        var sheetClosed = false;
                        showModalBottomSheet<void>(
                          context: context,
                          isDismissible: false,
                          enableDrag: false,
                          builder: (context) => SearchingDriverSheet(
                            onCancel: () {
                              sheetClosed = true;
                              Navigator.pop(context);
                            },
                          ),
                        );
                        await Future<void>.delayed(const Duration(milliseconds: 1800));
                        if (context.mounted && !sheetClosed) {
                          Navigator.pop(context);
                        }

                        setState(() => isSaving = false);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Booking created. Waiting for driver acceptance...'),
                          ),
                        );
                      },
                label: isSaving ? 'Submitting...' : 'Continue to Review',
                icon: Icons.arrow_forward_rounded,
                variant: AppButtonVariant.success,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final labels = ['Route', 'Review', 'Searching'];
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: List.generate(labels.length, (index) {
          final stepIndex = index + 1;
          final active = currentStep >= stepIndex;
          final color = active ? Theme.of(context).colorScheme.primary : Theme.of(context).dividerColor;
          return Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: color,
                  child: Text(
                    '$stepIndex',
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    labels[index],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: active ? null : Theme.of(context).hintColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).inputDecorationTheme.fillColor?.withValues(alpha: 0.55) ??
            Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Column(
          children: [
            Icon(icon, size: 18),
            const SizedBox(height: 6),
            Text(label, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 3),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Theme.of(context).inputDecorationTheme.fillColor?.withValues(alpha: 0.45) ??
            Theme.of(context).colorScheme.surfaceContainerHigh.withValues(alpha: 0.45),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        leading: Icon(icon, size: 20),
        title: Text(label, style: Theme.of(context).textTheme.labelLarge),
        subtitle: Text(value),
      ),
    );
  }
}
