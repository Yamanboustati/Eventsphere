import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProductFormState {
  final String name;
  final String price;
  final String quantity;
  final String description;
  final String imagePath;

  ProductFormState({
    this.name = '',
    this.price = '',
    this.quantity = '',
    this.description = '',
    this.imagePath = '',
  });

  ProductFormState copyWith({
    String? name,
    String? price,
    String? quantity,
    String? description,
    String? imagePath,
  }) {
    return ProductFormState(
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}

abstract class ProductFormEvent {}

class UpdateProductField extends ProductFormEvent {
  final String field;
  final String value;
  UpdateProductField(this.field, this.value);
}

class ProductFormBloc extends Bloc<ProductFormEvent, ProductFormState> {
  ProductFormBloc() : super(ProductFormState()) {
    on<UpdateProductField>((event, emit) {
      emit(_mapEventToState(event));
    });
  }

  ProductFormState _mapEventToState(UpdateProductField event) {
    switch (event.field) {
      case 'name':
        return state.copyWith(name: event.value);
      case 'price':
        return state.copyWith(price: event.value);
      case 'quantity':
        return state.copyWith(quantity: event.value);
      case 'description':
        return state.copyWith(description: event.value);
      case 'imagePath':
        return state.copyWith(imagePath: event.value);
      default:
        return state;
    }
  }
}

class AddProductPage extends StatelessWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductFormBloc(),
      child: const AddProductForm(),
    );
  }
}

class AddProductForm extends StatelessWidget {
  const AddProductForm({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.onSurface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<ProductFormBloc, ProductFormState>(
            builder: (context, state) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Add Product:",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Now please enter the product’s information:",
                      style: TextStyle(
                          color: colorScheme.onSecondaryContainer,
                          fontSize: 16),
                    ),
                    const SizedBox(height: 30),
                    _buildTextField(
                        context, "product Name", "name", colorScheme),
                    _buildTextField(context, "Price", "price", colorScheme),
                    _buildTextField(
                        context, "quantity", "quantity", colorScheme),
                    if (state.imagePath.isEmpty)
                      _buildAttachImageButton(
                          context, "Pick a Photo", colorScheme),
                    if (state.imagePath.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: GestureDetector(
                          onTap: () async {
                            final picker = ImagePicker();
                            final pickedFile = await picker.pickImage(
                                source: ImageSource.gallery);
                            if (pickedFile != null) {
                              context.read<ProductFormBloc>().add(
                                  UpdateProductField(
                                      'imagePath', pickedFile.path));
                            }
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.file(
                              File(state.imagePath),
                              height: 150,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    _buildTextField(
                        context, "Description", "description", colorScheme,
                        maxLines: 6),
                    const SizedBox(height: 30),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 60, vertical: 18),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          elevation: 6,
                        ),
                        onPressed: () {
                          print("Name: ${state.name}");
                          print("Price: ${state.price}");
                          print("Quantity: ${state.quantity}");
                          print("Description: ${state.description}");
                          print("Image: ${state.imagePath}");
                        },
                        child: const Text("Add Product",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      BuildContext context, String hint, String field, ColorScheme colorScheme,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        onChanged: (value) => context
            .read<ProductFormBloc>()
            .add(UpdateProductField(field, value)),
        maxLines: maxLines,
        style: TextStyle(color: colorScheme.onSecondaryContainer),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: colorScheme.onTertiary),
          filled: true,
          fillColor: colorScheme.tertiary,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildAttachImageButton(
      BuildContext context, String label, ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: colorScheme.tertiary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          shadowColor: colorScheme.shadow,
          elevation: 3,
        ),
        onPressed: () async {
          final picker = ImagePicker();
          final pickedFile =
              await picker.pickImage(source: ImageSource.gallery);
          if (pickedFile != null) {
            context
                .read<ProductFormBloc>()
                .add(UpdateProductField('imagePath', pickedFile.path));
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: TextStyle(color: colorScheme.onSecondaryContainer)),
            Icon(Icons.image, color: colorScheme.onSecondaryContainer),
          ],
        ),
      ),
    );
  }
}
