import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/create_event_bloc.dart';
import '../bloc/create_event_event.dart';
import '../bloc/create_event_state.dart';
import 'create_event_page.dart';

// ignore: must_be_immutable
class EventCategorySelectionPage extends StatefulWidget {
  final bool isVenueSelected;
  final String type;
  late int? serviceId;
  late int? productId;

  EventCategorySelectionPage({
    super.key,
    required this.type,
    required this.isVenueSelected,
    this.serviceId,
    this.productId,
  });

  @override
  State<EventCategorySelectionPage> createState() =>
      _EventCategorySelectionPageState();
}

class _EventCategorySelectionPageState
    extends State<EventCategorySelectionPage> {
  @override
  void initState() {
    super.initState();
    _loadCaregories();
  }

  void _loadCaregories() {
    context.read<CreateEventBloc>().add(GetEventCategoriesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Create Event:',
        onBackPressed: () => context.pop(),
      ),
      body: BlocBuilder<CreateEventBloc, CreateEventState>(
        builder: (context, state) {
          if (state is CreateEventLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is EventCategoriesLoaded) {
            return Padding(
              padding: const EdgeInsets.all(26),
              child: Column(
                children: [
                  Text(
                    "Choose the category of your event:",
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: context.colors.onSecondaryContainer,
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.categories.length,
                      itemBuilder: (context, index) {
                        final category = state.categories[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 20,
                          ),
                          child: ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                context.colors.tertiary,
                              ),
                              foregroundColor: WidgetStatePropertyAll(
                                context.colors.onSecondaryContainer,
                              ),
                            ),
                            onPressed: () async {
                              final result = await context.push(
                                CreateEventPage(
                                  categoryId: category.id,
                                  type: widget.type,
                                  serviceId: widget.serviceId,
                                  productId: widget.productId,
                                  isVenueSelected: widget.isVenueSelected,
                                ),
                              );
                              if (result == true) {
                                _loadCaregories();
                              }
                            },
                            child: Text(category.name),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          } else if (state is CreateEventError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("No categories available"));
        },
      ),
    );
  }
}
