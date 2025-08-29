import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';

class AddProductForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController quantityController;
  final TextEditingController descController;
  final File? selectedImage;
  final bool isLoading;
  final VoidCallback onPickImage;
  final VoidCallback onSubmit;

  const AddProductForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.priceController,
    required this.quantityController,
    required this.descController,
    required this.selectedImage,
    required this.isLoading,
    required this.onPickImage,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(26),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Now please enter the product information:",
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 34),
            TextFormField(
              controller: nameController,
              decoration: _inputDecoration(context, hintText: 'Product Name'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "product name is required";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: priceController,
              decoration: _inputDecoration(context, hintText: 'Price'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Price is required';
                }
                if (double.tryParse(value.trim()) == null) {
                  return 'Enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: quantityController,
              decoration: _inputDecoration(context, hintText: 'Quantity'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(320, 50),
                  backgroundColor: context.colors.tertiary,
                  foregroundColor: context.colors.onSecondaryContainer,
                ),
                icon: const Icon(Icons.photo),
                label: Text(
                  (selectedImage != null) ? 'Photo Selected' : 'Pick a Photo',
                ),
                onPressed: onPickImage,
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: descController,
              decoration: _inputDecoration(context, hintText: 'Description'),
              maxLines: 6,
            ),
            const SizedBox(height: 40),
            AppButton(
              onPressed: onSubmit,
              isLoading: isLoading,
              text: 'Add Product',
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hintText,
  }) {
    return InputDecoration(
      border: InputBorder.none,
      hintText: hintText,
      hintStyle: TextStyle(color: context.colors.onTertiary),
      filled: true,
      fillColor: context.colors.tertiary,
    );
  }
}
