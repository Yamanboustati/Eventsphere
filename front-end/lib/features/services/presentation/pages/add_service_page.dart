
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// State
class ServiceSelectionState {
  final List<String> indexServices;
  final String? selectedService;

  ServiceSelectionState({this.indexServices = const [], this.selectedService});

  ServiceSelectionState copyWith({
    List<String>? indexServices,
    String? selectedService,
  }) {
    return ServiceSelectionState(
      indexServices: indexServices ?? this.indexServices,
      selectedService: selectedService ?? this.selectedService,
    );
  }
}

/// Events
abstract class ServiceSelectionEvent {}

class LoadServices extends ServiceSelectionEvent {
  final List<String> services;
  LoadServices(this.services);
}

class SelectService extends ServiceSelectionEvent {
  final String service;
  SelectService(this.service);
}

/// Bloc
class ServiceSelectionBloc
    extends Bloc<ServiceSelectionEvent, ServiceSelectionState> {
  ServiceSelectionBloc() : super(ServiceSelectionState()) {
    on<LoadServices>((event, emit) {
      emit(state.copyWith(indexServices: event.services));
    });

    on<SelectService>((event, emit) {
      emit(state.copyWith(selectedService: event.service));
    });
  }
}

/// UI
class AddServicePage extends StatelessWidget {
  const AddServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (_) => ServiceSelectionBloc()
        ..add(LoadServices(["food", "event venue", "Decorations"])),
      child: Scaffold(
        backgroundColor: colorScheme.onSurface,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back,
                          color: colorScheme.onSecondary),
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
                  "Choose the service you want to serve event creators with:",
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
                const SizedBox(height: 30),
                BlocBuilder<ServiceSelectionBloc, ServiceSelectionState>(
                  builder: (context, state) {
                    return Column(
                      children: state.indexServices.map((service) {
                        final isSelected = state.selectedService == service;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSelected
                                  ? colorScheme.primary
                                  : colorScheme.tertiary,
                              foregroundColor: isSelected
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSecondaryContainer,
                              elevation: isSelected ? 6 : 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 30,
                              ),
                              shadowColor: colorScheme.shadow,
                            ),
                            onPressed: () {
                              context
                                  .read<ServiceSelectionBloc>()
                                  .add(SelectService(service));
                            },
                            child: Text(
                              service,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
