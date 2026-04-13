import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/business_owner/controllers/product_controller.dart';
import 'package:qride_app/shared/widgets/empty_state.dart';
import 'package:qride_app/shared/widgets/product_card.dart';

class HardwareScreen extends ConsumerWidget {
  const HardwareScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(myProductsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Hardware')),
      body: products.when(
        data: (data) {
          final hardware = data.where((item) => item.category == 'hardware').toList();
          if (hardware.isEmpty) return const EmptyState(message: 'No hardware items yet.');
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.78,
            ),
            itemCount: hardware.length,
            itemBuilder: (context, index) {
              final item = hardware[index];
              return ProductCard(
                name: item.name,
                priceText: 'PHP ${item.price.toStringAsFixed(2)}',
                imageUrl: item.imageUrl,
                onTap: () {},
              );
            },
          );
        },
        error: (error, _) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
