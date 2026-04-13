import 'package:flutter/material.dart';
import 'package:qride_app/features/profile/controllers/role_upgrade_controller.dart';
import 'package:qride_app/features/profile/widgets/status_card.dart';

class DriverApplicationStatusWidget extends StatelessWidget {
  const DriverApplicationStatusWidget({
    super.key,
    required this.application,
  });

  final DriverApplicationModel? application;

  @override
  Widget build(BuildContext context) {
    if (application == null) {
      return const StatusCard(
        title: 'No Driver Application Yet',
        message: 'Submit your details to apply as a driver.',
        type: StatusCardType.info,
      );
    }

    return switch (application!.status) {
      'approved' => const StatusCard(
          title: 'Application Approved',
          message: 'You are now a driver. Please use the Driver App.',
          type: StatusCardType.approved,
        ),
      'rejected' => const StatusCard(
          title: 'Application Rejected',
          message: 'Please review your details and submit again.',
          type: StatusCardType.rejected,
        ),
      _ => const StatusCard(
          title: 'Under Review',
          message: 'Your application is under review.',
          type: StatusCardType.pending,
        ),
    };
  }
}

