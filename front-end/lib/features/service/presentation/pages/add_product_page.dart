import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/add_product.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_event.dart';
import '../bloc/service_details_bloc/service_details_state.dart';
import '../widgets/add_product_form.dart';

class AddProductPage extends StatefulWidget {
  final String serviceId;

  const AddProductPage({super.key, required this.serviceId});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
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
    if (_formKey.currentState!.validate()) {
      final params = AddProductParams(
        serviceId: widget.serviceId,
        name: _nameController.text.trim(),
        price: double.parse(_priceController.text.trim()),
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
      context.read<ServiceDetailsBloc>().add(AddProductEvent(params: params));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Add Product:',
        onBackPressed: () => context.pop(),
      ),
      body: BlocListener<ServiceDetailsBloc, ServiceDetailsState>(
        listener: (context, state) {
          if (state is ProductAdded) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Product added!')));
            context.pop(true);
          } else if (state is ServiceDetailsLoading) {
            setState(() => isLoading = true);
          } else if (state is ServiceDetailsError) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: AddProductForm(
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
