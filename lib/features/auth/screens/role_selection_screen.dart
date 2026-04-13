import 'package:flutter/material.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String selectedRole = 'customer';

  @override
  void initState() {
    super.initState();
    widget.onSelected(selectedRole);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Role'),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'customer', label: Text('Customer')),
            ButtonSegment(value: 'business_owner', label: Text('Business Owner')),
          ],
          selected: {selectedRole},
          onSelectionChanged: (selection) {
            final value = selection.first;
            setState(() => selectedRole = value);
            widget.onSelected(value);
          },
        ),
      ],
    );
  }
}
