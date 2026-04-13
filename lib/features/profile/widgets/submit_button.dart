import 'package:flutter/material.dart';
import 'package:qride_app/shared/widgets/app_button.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AppButton(
        label: loading ? 'Submitting...' : label,
        onPressed: loading ? null : onPressed,
        icon: Icons.check_circle_outline_rounded,
        variant: AppButtonVariant.success,
      ),
    );
  }
}

