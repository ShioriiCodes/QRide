import 'package:flutter/material.dart';
import 'package:qride_app/core/theme/app_theme.dart';
import 'package:qride_app/shared/widgets/app_button.dart';

class SearchingDriverSheet extends StatefulWidget {
  const SearchingDriverSheet({super.key, required this.onCancel});

  final VoidCallback onCancel;

  @override
  State<SearchingDriverSheet> createState() => _SearchingDriverSheetState();
}

class _SearchingDriverSheetState extends State<SearchingDriverSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 6),
          const Text(
            'Looking for drivers...',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Text('Please wait while we match your booking request.'),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(context).inputDecorationTheme.fillColor?.withValues(alpha: 0.5) ??
                  Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
            ),
            child: const Row(
              children: [
                Icon(Icons.timelapse_rounded, size: 18, color: AppTheme.brandBlue),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Usually takes 10-30 seconds in busy areas.',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final value = _controller.value;
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  final scale = 0.8 + (value + index * 0.2) % 1 * 0.45;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    width: 14 * scale,
                    height: 14 * scale,
                    decoration: const BoxDecoration(
                      color: AppTheme.brandGreen,
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              );
            },
          ),
          const SizedBox(height: 20),
          AppButton(
            label: 'Cancel',
            variant: AppButtonVariant.outline,
            onPressed: widget.onCancel,
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}
