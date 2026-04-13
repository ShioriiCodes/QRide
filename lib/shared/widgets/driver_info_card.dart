import 'package:flutter/material.dart';
import 'package:qride_app/shared/widgets/app_button.dart';

class DriverInfoCard extends StatelessWidget {
  const DriverInfoCard({
    super.key,
    required this.name,
    required this.vehicle,
    required this.statusText,
    required this.onChat,
    required this.onCall,
  });

  final String name;
  final String vehicle;
  final String statusText;
  final VoidCallback onChat;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(statusText, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Row(
              children: [
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 10),
                Expanded(child: Text('$name • $vehicle')),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: AppButton(label: 'Chat', icon: Icons.chat_bubble_outline, onPressed: onChat)),
                const SizedBox(width: 10),
                Expanded(
                  child: AppButton(
                    label: 'Call',
                    icon: Icons.call,
                    onPressed: onCall,
                    variant: AppButtonVariant.outline,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
