import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/orders.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_state.dart';

class AcceptedReservationTapWidget extends StatelessWidget {
  const AcceptedReservationTapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServiceDetailsBloc, ServiceDetailsState>(
      listener: (context, state) {
        if (state is ServiceDetailsError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is ServiceDetailsInitial || state is ServiceDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AcceptedTabLoaded) {
          final List<Orders> orders = state.order;
          return state.order.isEmpty
              ? EmptyListView(name: "Accepted Reservation")
              : ListView.separated(
                padding: EdgeInsets.all(20),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: context.colors.onSurface,
                      boxShadow: [
                        BoxShadow(
                          color: context.colors.primaryContainer,
                          offset: Offset(2, 2),
                          blurRadius: 5,
                        ),
                        BoxShadow(
                          color: context.colors.primaryContainer,
                          offset: Offset(-2, -2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                "my service name: ",
                                style: context.textTheme.labelSmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                orders[index].serviceName,
                                style: context.textTheme.labelSmall,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "cost: ",
                                style: context.textTheme.labelSmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                orders[index].cost.toString(),
                                style: context.textTheme.labelSmall,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "phone number: ",
                                style: context.textTheme.labelSmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "+963${orders[index].phoneNumber}",
                                style: context.textTheme.labelSmall,
                              ),
                            ],
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "products: ",
                                  style: context.textTheme.labelSmall!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                ...orders[index].productsName.map(
                                  (productName) => Text(
                                    "   $productName",
                                    style: context.textTheme.labelSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 20),
              );
        } else if (state is ServiceDetailsError) {
          return Center(child: Text(state.message));
        }
        return const Center(child: Text(""));
      },
    );
  }
}
