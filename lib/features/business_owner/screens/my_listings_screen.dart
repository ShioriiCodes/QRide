import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/business_owner/controllers/product_controller.dart';
import 'package:qride_app/shared/widgets/empty_state.dart';
import 'package:qride_app/shared/widgets/product_card.dart';

class MyListingsScreen extends ConsumerWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(myProductsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My Listings')),
      body: products.when(
        data: (data) => data.isEmpty
            ? const EmptyState(message: 'No listings yet.')
            : GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.82,
                ),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  return ProductCard(
                    name: item.name,
                    priceText: '${item.category.toUpperCase()} • PHP ${item.price.toStringAsFixed(2)}',
                    imageUrl: item.imageUrl,
                    onTap: () {},
                  );
                },
              ),
        error: (error, _) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
