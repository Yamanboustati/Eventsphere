
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'location_page.dart';

class ServiceDetailsState {
  final String name;
  final String location;
  final String imagePath;
  final String description;
  final String selectedCategory;

  ServiceDetailsState({
    this.name = '',
    this.location = '',
    this.imagePath = '',
    this.description = '',
    this.selectedCategory = '',
  });

  ServiceDetailsState copyWith({
    String? name,
    String? location,
    String? imagePath,
    String? description,
    String? selectedCategory,
  }) {
    return ServiceDetailsState(
      name: name ?? this.name,
      location: location ?? this.location,
      imagePath: imagePath ?? this.imagePath,
      description: description ?? this.description,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

abstract class ServiceDetailsEvent {}

class UpdateField extends ServiceDetailsEvent {
  final String field;
  final String value;
  UpdateField(this.field, this.value);
}

class ServiceDetailsBloc extends Bloc<ServiceDetailsEvent, ServiceDetailsState> {
  ServiceDetailsBloc() : super(ServiceDetailsState()) {
    on<UpdateField>((event, emit) {
      switch (event.field) {
        case 'name':
          emit(state.copyWith(name: event.value));
          break;
        case 'location':
          emit(state.copyWith(location: event.value));
          break;
        case 'imagePath':
          emit(state.copyWith(imagePath: event.value));
          break;
        case 'description':
          emit(state.copyWith(description: event.value));
          break;
        case 'selectedCategory':
          emit(state.copyWith(selectedCategory: event.value));
          break;
      }
    });
  }
}

class AddServiceDetailsPage extends StatelessWidget {
  final List<String> selectService;

  const AddServiceDetailsPage({super.key, required this.selectService});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServiceDetailsBloc(),
      child: AddServiceDetailsForm(selectService: selectService),
    );
  }
}

class AddServiceDetailsForm extends StatelessWidget {
  final List<String> selectService;

  const AddServiceDetailsForm({super.key, required this.selectService});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.onSurface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<ServiceDetailsBloc, ServiceDetailsState>(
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
                          "Add Service:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: colorScheme.onSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Now please enter the service’s information:",
                      style: TextStyle(color: colorScheme.onSecondaryContainer, fontSize: 16),
                    ),
                    const SizedBox(height: 20),
                    Column(
                      children: selectService.map((category) {
                        final isSelected = state.selectedCategory == category;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSelected ? colorScheme.primary : colorScheme.tertiary,
                              foregroundColor: isSelected ? colorScheme.onPrimary : colorScheme.onSecondaryContainer,
                              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 30),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: isSelected ? 6 : 2,
                              shadowColor: colorScheme.shadow,
                            ),
                            onPressed: () {
                              context.read<ServiceDetailsBloc>().add(UpdateField('selectedCategory', category));
                            },
                            child: Text(category, style: const TextStyle(fontSize: 16)),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(context, 'Service’s Name', 'name', colorScheme),
                    _buildButtonField(context, 'Location', Icons.location_on, 'location', colorScheme),
                    _buildButtonField(context, 'Attach Image', Icons.image, 'imagePath', colorScheme),
                    if (state.imagePath.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                File(state.imagePath),
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    final picker = ImagePicker();
                                    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                                    if (pickedFile != null) {
                                      context.read<ServiceDetailsBloc>().add(UpdateField('imagePath', pickedFile.path));
                                    }
                                  },
                                  icon: const Icon(Icons.edit),
                                  label: const Text("Change"),
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    backgroundColor: colorScheme.primary,
                                    foregroundColor: colorScheme.onPrimary,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                OutlinedButton.icon(
                                  onPressed: () {
                                    context.read<ServiceDetailsBloc>().add(UpdateField('imagePath', ''));
                                  },
                                  icon: const Icon(Icons.delete_outline),
                                  label: const Text("Remove"),
                                  style: OutlinedButton.styleFrom(
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    side: BorderSide(color: colorScheme.primary),
                                    foregroundColor: colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    _buildTextField(context, 'Description', 'description', colorScheme, maxLines: 6),
                    const SizedBox(height: 30),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 6,
                        ),
                        onPressed: () {
                          print('Category: ${state.selectedCategory}');
                          print('Name: ${state.name}');
                          print('Location: ${state.location}');
                          print('Image: ${state.imagePath}');
                          print('Description: ${state.description}');
                        },
                        child: const Text("Next", style: TextStyle(fontWeight: FontWeight.bold)),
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

  Widget _buildTextField(BuildContext context, String hint, String field, ColorScheme colorScheme, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        onChanged: (value) => context.read<ServiceDetailsBloc>().add(UpdateField(field, value)),
        maxLines: maxLines,
        style: TextStyle(color: colorScheme.onSecondaryContainer),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: colorScheme.onTertiary),
          filled: true,
          fillColor: colorScheme.tertiary,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildButtonField(BuildContext context, String label, IconData icon, String field, ColorScheme colorScheme) {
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
          if (field == 'location') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LocationPage()),
            ).then((result) {
              if (result != null && result is Map<String, double>) {
                final coordinates = 'Lat: ${result['latitude']}, Lng: ${result['longitude']}';
                context.read<ServiceDetailsBloc>().add(UpdateField(field, coordinates));
              }
            });
          } else if (field == 'imagePath') {
            final picker = ImagePicker();
            final pickedFile = await picker.pickImage(source: ImageSource.gallery);
            if (pickedFile != null) {
              context.read<ServiceDetailsBloc>().add(UpdateField(field, pickedFile.path));
            }
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: colorScheme.onSecondaryContainer)),
            Icon(icon, color: colorScheme.onSecondaryContainer),
          ],
        ),
      ),
    );
  }
}
