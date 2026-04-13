import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/profile/controllers/role_upgrade_controller.dart';
import 'package:qride_app/features/profile/widgets/driver_application_status_widget.dart';
import 'package:qride_app/features/profile/widgets/form_text_field.dart';
import 'package:qride_app/features/profile/widgets/section_card.dart';
import 'package:qride_app/features/profile/widgets/submit_button.dart';

class BecomeDriverScreen extends ConsumerStatefulWidget {
  const BecomeDriverScreen({super.key});

  @override
  ConsumerState<BecomeDriverScreen> createState() => _BecomeDriverScreenState();
}

class _BecomeDriverScreenState extends ConsumerState<BecomeDriverScreen> {
  final _formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final vehicleTypeController = TextEditingController();
  final plateNumberController = TextEditingController();
  final licenseNumberController = TextEditingController();
  final additionalNotesController = TextEditingController();
  bool initialized = false;
  bool isSubmitting = false;

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    vehicleTypeController.dispose();
    plateNumberController.dispose();
    licenseNumberController.dispose();
    additionalNotesController.dispose();
    super.dispose();
  }

  void _initFromProfile() {
    if (initialized) return;
    final profile = ref.read(authControllerProvider).value;
    if (profile != null) {
      fullNameController.text = profile.fullName;
      phoneController.text = profile.phone;
    }
    initialized = true;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isSubmitting = true);
    try {
      await ref.read(roleUpgradeControllerProvider).submitDriverApplication(
            fullName: fullNameController.text.trim(),
            phone: phoneController.text.trim(),
            vehicleType: vehicleTypeController.text.trim(),
            plateNumber: plateNumberController.text.trim(),
            licenseNumber: licenseNumberController.text.trim(),
            additionalNotes: additionalNotesController.text.trim(),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Driver application submitted.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to submit application: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _initFromProfile();
    final applicationState = ref.watch(driverApplicationProvider);
    final hasPendingOrApproved = applicationState.value != null &&
        (applicationState.value!.status == 'pending' || applicationState.value!.status == 'approved');

    return Scaffold(
      appBar: AppBar(title: const Text('Become a Driver')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Driver Application Status',
            subtitle: 'Your latest application status',
            child: applicationState.when(
              data: (application) => DriverApplicationStatusWidget(application: application),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Text('Failed to load status: $error'),
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Driver Details',
            subtitle: hasPendingOrApproved
                ? 'Application editing is disabled while waiting for review.'
                : 'Complete the form to submit your driver application.',
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  FormTextField(
                    label: 'Full Name',
                    controller: fullNameController,
                    prefixIcon: Icons.person_outline_rounded,
                    readOnly: true,
                    validator: (value) => (value == null || value.trim().isEmpty) ? 'Full name is required' : null,
                  ),
                  const SizedBox(height: 12),
                  FormTextField(
                    label: 'Phone Number',
                    controller: phoneController,
                    prefixIcon: Icons.call_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (value) => (value == null || value.trim().isEmpty) ? 'Phone number is required' : null,
                  ),
                  const SizedBox(height: 12),
                  FormTextField(
                    label: 'Vehicle Type',
                    hintText: 'e.g. Motorcycle, Car, Tricycle',
                    controller: vehicleTypeController,
                    prefixIcon: Icons.directions_car_outlined,
                    validator: (value) => (value == null || value.trim().isEmpty) ? 'Vehicle type is required' : null,
                  ),
                  const SizedBox(height: 12),
                  FormTextField(
                    label: 'Plate Number',
                    controller: plateNumberController,
                    prefixIcon: Icons.pin_outlined,
                    validator: (value) => (value == null || value.trim().isEmpty) ? 'Plate number is required' : null,
                  ),
                  const SizedBox(height: 12),
                  FormTextField(
                    label: 'License Number (Optional)',
                    controller: licenseNumberController,
                    prefixIcon: Icons.badge_outlined,
                  ),
                  const SizedBox(height: 12),
                  FormTextField(
                    label: 'Additional Notes',
                    hintText: 'Any extra details for review',
                    controller: additionalNotesController,
                    prefixIcon: Icons.notes_outlined,
                    maxLines: 4,
                  ),
                  const SizedBox(height: 18),
                  SubmitButton(
                    label: 'Submit Driver Application',
                    loading: isSubmitting,
                    onPressed: hasPendingOrApproved ? null : _submit,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

