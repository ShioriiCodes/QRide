import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/auth/controllers/auth_controller.dart';
import 'package:qride_app/features/auth/screens/welcome_screen.dart';
import 'package:qride_app/features/business_owner/screens/manage_products_screen.dart';
import 'package:qride_app/features/profile/controllers/role_upgrade_controller.dart';
import 'package:qride_app/features/profile/screens/become_business_owner_screen.dart';
import 'package:qride_app/features/profile/screens/become_driver_screen.dart';
import 'package:qride_app/features/profile/widgets/driver_application_status_widget.dart';
import 'package:qride_app/features/profile/widgets/status_card.dart';
import 'package:qride_app/shared/widgets/app_button.dart';
import 'package:qride_app/shared/widgets/empty_state.dart';
import 'package:qride_app/features/profile/widgets/section_card.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final profile = authState.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: profile == null
          ? const EmptyState(message: 'No profile loaded')
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SectionCard(
                  title: 'Account Info',
                  child: Column(
                    children: [
                      ListTile(title: const Text('Full Name'), subtitle: Text(profile.fullName)),
                      ListTile(title: const Text('Email'), subtitle: Text(profile.email)),
                      ListTile(title: const Text('Phone'), subtitle: Text(profile.phone)),
                      ListTile(title: const Text('Role'), subtitle: Text(profile.role)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _RoleSection(profileRole: profile.role),
                const SizedBox(height: 12),
                AppButton(
                  onPressed: () async {
                    await ref.read(authControllerProvider.notifier).logout();
                    if (!context.mounted) return;
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (route) => false,
                    );
                  },
                  label: 'Logout',
                  icon: Icons.logout_rounded,
                  variant: AppButtonVariant.outline,
                ),
              ],
            ),
    );
  }
}

class _RoleSection extends ConsumerWidget {
  const _RoleSection({required this.profileRole});

  final String profileRole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverApplication = ref.watch(driverApplicationProvider);

    if (profileRole == 'driver') {
      return const SectionCard(
        title: 'Driver Account',
        subtitle: 'Role status',
        child: StatusCard(
          title: 'Driver Access Active',
          message: 'You are now a driver. Please use the Driver App.',
          type: StatusCardType.approved,
        ),
      );
    }

    if (profileRole == 'business_owner') {
      return SectionCard(
        title: 'Business Owner Actions',
        subtitle: 'Manage your business and optional driver onboarding',
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: AppButton(
                label: 'Manage Business',
                icon: Icons.storefront_outlined,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManageProductsScreen()),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                label: 'Apply as Driver (Optional)',
                icon: Icons.local_shipping_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BecomeDriverScreen()),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return SectionCard(
      title: 'Upgrade Account',
      subtitle: 'Unlock additional capabilities in QRide',
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Become a Business Owner',
              icon: Icons.store_mall_directory_outlined,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BecomeBusinessOwnerScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Become a Driver',
              icon: Icons.motorcycle_outlined,
              variant: AppButtonVariant.outline,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BecomeDriverScreen()),
              ),
            ),
          ),
          const SizedBox(height: 10),
          driverApplication.when(
            data: (application) => DriverApplicationStatusWidget(application: application),
            loading: () => const SizedBox.shrink(),
            error: (_, _) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
