import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_event.dart';
import '../bloc/service_details_bloc/service_details_state.dart';
import 'add_service_page.dart';

class CategorySelectionPage extends StatefulWidget {
  const CategorySelectionPage({super.key});

  @override
  State<CategorySelectionPage> createState() => _CategorySelectionPageState();
}

class _CategorySelectionPageState extends State<CategorySelectionPage> {
  @override
  void initState() {
    super.initState();
    context.read<ServiceDetailsBloc>().add(GetCategoriesEvent());
  }

  void _goBackToServicesPage() {
    context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Add Service:',
        onBackPressed: () => context.pop(),
      ),
      body: BlocBuilder<ServiceDetailsBloc, ServiceDetailsState>(
        builder: (context, state) {
          if (state is ServiceDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategoriesLoaded) {
            return Padding(
              padding: const EdgeInsets.all(26),
              child: Column(
                children: [
                  Text(
                    "Choose the service you want to serve event creators with:",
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
                            horizontal: 70,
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
                                AddServicePage(categoryId: category.id),
                              );
                              if (result == true) {
                                _goBackToServicesPage();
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
          } else if (state is ServiceDetailsError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("No categories available"));
        },
      ),
    );
  }
}
