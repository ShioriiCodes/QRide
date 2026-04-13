import 'package:flutter/material.dart';
import 'package:qride_app/core/theme/app_theme.dart';

enum AppButtonVariant { primary, success, outline }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    final child = icon == null
        ? Text(label)
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [Icon(icon, size: 18), const SizedBox(width: 8), Text(label)],
          );

    switch (variant) {
      case AppButtonVariant.success:
        return FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppTheme.brandGreen),
          onPressed: onPressed,
          child: child,
        );
      case AppButtonVariant.outline:
        return OutlinedButton(onPressed: onPressed, child: child);
      case AppButtonVariant.primary:
        return FilledButton(onPressed: onPressed, child: child);
    }
  }
}
