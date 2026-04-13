import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/features/business_owner/controllers/product_controller.dart';
import 'package:qride_app/features/business_owner/screens/add_edit_product_screen.dart';
import 'package:qride_app/shared/widgets/empty_state.dart';
import 'package:qride_app/shared/widgets/product_card.dart';

class ManageProductsScreen extends ConsumerWidget {
  const ManageProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(myProductsProvider);
    final controller = ProductController();
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Products')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEditProductScreen())),
        child: const Icon(Icons.add),
      ),
      body: products.when(
        data: (data) {
          if (data.isEmpty) return const EmptyState(message: 'No products yet.');
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.82,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return Stack(
                children: [
                  ProductCard(
                    name: item.name,
                    priceText: 'PHP ${item.price.toStringAsFixed(2)}',
                    imageUrl: item.imageUrl,
                    onTap: () {},
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => AddEditProductScreen(product: item)),
                          );
                          return;
                        }
                        controller.deleteProduct(item.id);
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                  ),
                ],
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
