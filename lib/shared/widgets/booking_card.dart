import 'package:flutter/material.dart';
import 'package:qride_app/shared/widgets/app_card.dart';

class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.title,
    required this.routeText,
    required this.status,
    required this.fareText,
  });

  final String title;
  final String routeText;
  final String status;
  final String fareText;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const Spacer(),
              Chip(label: Text(status)),
            ],
          ),
          const SizedBox(height: 6),
          Text(routeText, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          Text(fareText, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
