import 'package:flutter/material.dart';
import 'package:qride_app/shared/widgets/app_card.dart';

class MapNotConfiguredView extends StatelessWidget {
  const MapNotConfiguredView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: AppCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.map_outlined, size: 44),
              SizedBox(height: 10),
              Text(
                'Google Maps is not configured yet.',
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 6),
              Text(
                'Add your Maps API key in env.dart and AndroidManifest to enable map view.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
