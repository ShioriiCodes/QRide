import 'package:flutter/material.dart';

enum StatusCardType { pending, approved, rejected, info }

class StatusCard extends StatelessWidget {
  const StatusCard({
    super.key,
    required this.title,
    required this.message,
    required this.type,
  });

  final String title;
  final String message;
  final StatusCardType type;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ({Color bg, Color fg, IconData icon}) style = switch (type) {
      StatusCardType.pending => (bg: Colors.amber.withValues(alpha: 0.16), fg: Colors.amber.shade800, icon: Icons.hourglass_top_rounded),
      StatusCardType.approved => (bg: Colors.green.withValues(alpha: 0.16), fg: Colors.green.shade800, icon: Icons.verified_rounded),
      StatusCardType.rejected => (bg: scheme.error.withValues(alpha: 0.14), fg: scheme.error, icon: Icons.cancel_rounded),
      StatusCardType.info => (bg: scheme.primary.withValues(alpha: 0.14), fg: scheme.primary, icon: Icons.info_outline_rounded),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: style.bg,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(style.icon, color: style.fg),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: style.fg,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(message),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

