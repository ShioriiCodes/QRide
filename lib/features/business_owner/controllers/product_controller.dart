import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/core/services/supabase_service.dart';
import 'package:qride_app/data/models/product_model.dart';

final myProductsProvider = StreamProvider.autoDispose<List<ProductModel>>((ref) {
  if (!SupabaseService.isInitialized) {
    return Stream.value(const []);
  }
  final user = SupabaseService.client.auth.currentUser;
  if (user == null) {
    return Stream.value(const []);
  }
  return SupabaseService.client
      .from('products')
      .stream(primaryKey: ['id'])
      .eq('owner_id', user.id)
      .order('created_at')
      .map((rows) => rows.map(ProductModel.fromJson).toList().reversed.toList());
});

class ProductController {
  Future<void> saveProduct({
    String? productId,
    required String category,
    required String name,
    required String description,
    required double price,
    required String imageUrl,
    required bool isAvailable,
  }) async {
    if (!SupabaseService.isInitialized) {
      throw Exception('Supabase is not configured.');
    }
    final user = SupabaseService.client.auth.currentUser;
    if (user == null) {
      throw Exception('Please login first.');
    }
    final payload = {
      'owner_id': user.id,
      'category': category,
      'name': name,
      'description': description,
      'price': price,
      'image_url': imageUrl,
      'is_available': isAvailable,
    };
    if (productId == null) {
      await SupabaseService.client.from('products').insert(payload);
    } else {
      await SupabaseService.client.from('products').update(payload).eq('id', productId);
    }
  }

  Future<void> deleteProduct(String productId) async {
    if (!SupabaseService.isInitialized) {
      throw Exception('Supabase is not configured.');
    }
    await SupabaseService.client.from('products').delete().eq('id', productId);
  }
}
