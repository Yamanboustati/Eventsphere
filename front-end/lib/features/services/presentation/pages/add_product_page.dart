import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'location_page.dart';

class ServiceDetailsState {
  final String name;
  final String location;
  final String imagePath;
  final String description;

  ServiceDetailsState({
    this.name = '',
    this.location = '',
    this.imagePath = '',
    this.description = '',
  });

  ServiceDetailsState copyWith({
    String? name,
    String? location,
    String? imagePath,
    String? description,
  }) {
    return ServiceDetailsState(
      name: name ?? this.name,
      location: location ?? this.location,
      imagePath: imagePath ?? this.imagePath,
      description: description ?? this.description,
    );
  }
}

abstract class ServiceDetailsEvent {}

class UpdateField extends ServiceDetailsEvent {
  final String field;
  final String value;
  UpdateField(this.field, this.value);
}

class ServiceDetailsBloc
    extends Bloc<ServiceDetailsEvent, ServiceDetailsState> {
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
      }
    });
  }
}

class AddServiceDetailsPage extends StatelessWidget {
  final String selectedService;

  const AddServiceDetailsPage({super.key, required this.selectedService});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.onSurface,
      body: SafeArea(
        child: BlocProvider(
          create: (_) => ServiceDetailsBloc(),
          child: Padding(
            padding: const EdgeInsets.all(20),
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
                    const Text(
                      "Add Service:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  "Now please enter the service’s information:",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 30),
                _buildTextField(context, 'Service’s Name', 'name'),
                _buildButtonField(
                    context, 'Location', Icons.location_on, 'location'),
                _buildButtonField(
                    context, 'Attach Image', Icons.image, 'imagePath'),
                _buildTextField(context, 'Description', 'description',
                    maxLines: 6),
                const SizedBox(height: 30),
                BlocBuilder<ServiceDetailsBloc, ServiceDetailsState>(
                  builder: (context, state) {
                    return Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 60, vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 6,
                        ),
                        onPressed: () {
                          print('Selected Service: $selectedService');
                          print('Name: ${state.name}');
                          print('Location: ${state.location}');
                          print('Image: ${state.imagePath}');
                          print('Description: ${state.description}');
                        },
                        child: const Text("Next",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, String hint, String field,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        onChanged: (value) =>
            context.read<ServiceDetailsBloc>().add(UpdateField(field, value)),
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

  Widget _buildButtonField(
      BuildContext context, String label, IconData icon, String field) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: const Color(0xFFD0ECEC),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          shadowColor: Colors.black,
          elevation: 3,
        ),
        onPressed: () {
          if (field == 'location') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LocationPage()),
            ).then((result) {
              if (result != null && result is Map<String, double>) {
                final coordinates =
                    'Lat: ${result['latitude']}, Lng: ${result['longitude']}';
                context
                    .read<ServiceDetailsBloc>()
                    .add(UpdateField(field, coordinates));
              }
            });
          } else {
            context
                .read<ServiceDetailsBloc>()
                .add(UpdateField(field, 'mock_value'));
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: TextStyle(color: colorScheme.onSecondaryContainer)),
            Icon(icon, color: colorScheme.onSecondaryContainer),
          ],
        ),
      ),
    );
  }
}
