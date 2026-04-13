import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/business_owner/screens/business_owner_home_screen.dart';
import 'package:qride_app/features/profile/controllers/role_upgrade_controller.dart';
import 'package:qride_app/features/profile/widgets/form_text_field.dart';
import 'package:qride_app/features/profile/widgets/section_card.dart';
import 'package:qride_app/features/profile/widgets/submit_button.dart';

class BecomeBusinessOwnerScreen extends ConsumerStatefulWidget {
  const BecomeBusinessOwnerScreen({super.key});

  @override
  ConsumerState<BecomeBusinessOwnerScreen> createState() => _BecomeBusinessOwnerScreenState();
}

class _BecomeBusinessOwnerScreenState extends ConsumerState<BecomeBusinessOwnerScreen> {
  final _formKey = GlobalKey<FormState>();
  final businessNameController = TextEditingController();
  final businessTypeController = TextEditingController();
  final addressController = TextEditingController();
  final descriptionController = TextEditingController();
  bool isSubmitting = false;

  @override
  void dispose() {
    businessNameController.dispose();
    businessTypeController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isSubmitting = true);
    try {
      await ref.read(roleUpgradeControllerProvider).becomeBusinessOwner(
            businessName: businessNameController.text.trim(),
            businessType: businessTypeController.text.trim(),
            address: addressController.text.trim(),
            description: descriptionController.text.trim(),
          );
      await ref.read(authControllerProvider.notifier).loadCurrentProfile();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Business profile created successfully.')),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const BusinessOwnerHomeScreen()),
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to upgrade role: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Become a Business Owner')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SectionCard(
              title: 'Business Onboarding',
              subtitle: 'Set up your business to unlock owner features.',
              child: SizedBox.shrink(),
            ),
            const SizedBox(height: 12),
            FormTextField(
              label: 'Business Name',
              hintText: 'e.g. Palawan Eats',
              prefixIcon: Icons.storefront_outlined,
              controller: businessNameController,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Business name is required' : null,
            ),
            const SizedBox(height: 12),
            FormTextField(
              label: 'Business Type',
              hintText: 'Food, Hardware, Mixed',
              prefixIcon: Icons.category_outlined,
              controller: businessTypeController,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Business type is required' : null,
            ),
            const SizedBox(height: 12),
            FormTextField(
              label: 'Address',
              hintText: 'Business address',
              prefixIcon: Icons.location_on_outlined,
              controller: addressController,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Address is required' : null,
            ),
            const SizedBox(height: 12),
            FormTextField(
              label: 'Description',
              hintText: 'Tell customers about your business',
              prefixIcon: Icons.notes_outlined,
              controller: descriptionController,
              maxLines: 4,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Description is required' : null,
            ),
            const SizedBox(height: 18),
            SubmitButton(
              label: 'Submit and Upgrade Role',
              loading: isSubmitting,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

