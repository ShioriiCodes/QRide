import 'package:flutter/material.dart';
import 'package:qride_app/data/models/product_model.dart';
import 'package:qride_app/features/business_owner/controllers/product_controller.dart';
import 'package:qride_app/shared/widgets/app_button.dart';
import 'package:qride_app/shared/widgets/app_card.dart';
import 'package:qride_app/shared/widgets/app_text_field.dart';

class AddEditProductScreen extends StatefulWidget {
  const AddEditProductScreen({super.key, this.product});

  final ProductModel? product;

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final imageController = TextEditingController();
  String category = 'food';
  bool isAvailable = true;
  bool isSaving = false;
  final controller = ProductController();

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    if (product != null) {
      category = product.category;
      isAvailable = product.isAvailable;
      nameController.text = product.name;
      descriptionController.text = product.description;
      priceController.text = product.price.toString();
      imageController.text = product.imageUrl;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Add Product' : 'Edit Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppCard(
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    items: const [
                      DropdownMenuItem(value: 'food', child: Text('Food')),
                      DropdownMenuItem(value: 'hardware', child: Text('Hardware')),
                    ],
                    onChanged: (value) => setState(() => category = value ?? 'food'),
                    decoration: const InputDecoration(labelText: 'Category'),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(controller: nameController, hintText: 'Name', prefixIcon: Icons.label_outline),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: descriptionController,
                    hintText: 'Description',
                    prefixIcon: Icons.description_outlined,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Price',
                      prefixIcon: Icon(Icons.payments_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(controller: imageController, hintText: 'Image URL', prefixIcon: Icons.image_outlined),
                  SwitchListTile(
                    title: const Text('Available'),
                    value: isAvailable,
                    onChanged: (value) => setState(() => isAvailable = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            AppButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      setState(() => isSaving = true);
                      await controller.saveProduct(
                        productId: widget.product?.id,
                        category: category,
                        name: nameController.text.trim(),
                        description: descriptionController.text.trim(),
                        price: double.tryParse(priceController.text) ?? 0,
                        imageUrl: imageController.text.trim(),
                        isAvailable: isAvailable,
                      );
                      setState(() => isSaving = false);
                      if (!context.mounted) return;
                      Navigator.pop(context);
                    },
              label: isSaving ? 'Saving...' : 'Save Product',
              icon: Icons.save_outlined,
              variant: AppButtonVariant.success,
            ),
          ],
        ),
      ),
    );
  }
}
