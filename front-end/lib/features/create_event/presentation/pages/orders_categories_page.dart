import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../service/presentation/bloc/service_details_bloc/service_details_bloc.dart';
import '../../../service/presentation/bloc/service_details_bloc/service_details_event.dart';
import '../../../service/presentation/bloc/service_details_bloc/service_details_state.dart';
import 'create_tickets_page.dart';
import 'invitation_page.dart';
import 'orders_services_page.dart';

class OrdersCategoriesPage extends StatefulWidget {
  final int eventId;
  final String type;
  final bool isFromMyEvent;

  const OrdersCategoriesPage({
    super.key,
    required this.eventId,
    required this.type,
    required this.isFromMyEvent,
  });

  @override
  State<OrdersCategoriesPage> createState() => _OrdersCategoriesPageState();
}

class _OrdersCategoriesPageState extends State<OrdersCategoriesPage> {
  @override
  void initState() {
    super.initState();
    context.read<ServiceDetailsBloc>().add(GetCategoriesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                context.colors.surfaceContainer,
                context.colors.onSurfaceVariant,
              ],
            ),
          ),
          child: AppBar(
            title: Text(
              'Order Services',
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
          ),
        ),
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
                    "Now please If you want a specific service, choose it:",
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
                            onPressed: () {
                              context.push(
                                OrdersServicesPage(
                                  categoryId: category.id,
                                  type: widget.type,
                                  eventId: widget.eventId,
                                  isFromMyEvent: widget.isFromMyEvent,
                                ),
                              );
                            },
                            child: Text(category.name),
                          ),
                        );
                      },
                    ),
                  ),
                  AppButton(
                    onPressed: () {
                      if (widget.isFromMyEvent == true) {
                        context.pushReplacement(HomePage());
                      } else if (widget.type == "public") {
                        context.pushReplacement(
                          CreateTicketsPage(
                            eventId: widget.eventId,
                          ),
                        );
                      } else if (widget.type == "private") {
                        context.pushReplacement(
                          InvitationPage(eventId: widget.eventId),
                        );
                      }
                    },
                    isLoading: false,
                    text: 'Done with services',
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
