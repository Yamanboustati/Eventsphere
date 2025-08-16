import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/update_product.dart';
import '../bloc/product_details_bloc/product_details_bloc.dart';
import '../bloc/product_details_bloc/product_details_event.dart';
import '../bloc/product_details_bloc/product_details_state.dart';
import '../widgets/edit_product_form.dart';

class EditProductPage extends StatefulWidget {
  final String serviceId;
  final String productId;

  const EditProductPage({
    super.key,
    required this.serviceId,
    required this.productId,
  });

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _descController = TextEditingController();

  bool isLoading = false;
  File? selectedImage;

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  void _submit() {
    final params = UpdateProductParams(
      productId: widget.productId,
      serviceId: widget.serviceId,
      name:
          _nameController.text.trim().isEmpty
              ? null
              : _nameController.text.trim(),
      price:
          _priceController.text.trim().isEmpty
              ? null
              : double.parse(_priceController.text.trim()),
      description:
          _descController.text.trim().isEmpty
              ? null
              : _descController.text.trim(),
      quantity:
          _quantityController.text.trim().isEmpty
              ? null
              : _quantityController.text.trim(),
      photo: selectedImage?.path,
    );
    context.read<ProductDetailsBloc>().add(UpdateProductEvent(params: params));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Edit Product:',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: BlocListener<ProductDetailsBloc, ProductDetailsState>(
        listener: (context, state) {
          if (state is ProductUpdated) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Product updated!')));
            context.pop(true);
          } else if (state is ProductDetailsLoading) {
            setState(() => isLoading = true);
          } else if (state is ProductDetailsError) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: EditProductForm(
          formKey: _formKey,
          nameController: _nameController,
          priceController: _priceController,
          quantityController: _quantityController,
          descController: _descController,
          selectedImage: selectedImage,
          isLoading: isLoading,
          onPickImage: _pickImage,
          onSubmit: _submit,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    _descController.dispose();
    super.dispose();
  }
}
