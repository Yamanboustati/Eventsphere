import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/orders.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_state.dart';

class RejectedReservationTapWidget extends StatelessWidget {
  const RejectedReservationTapWidget({super.key});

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
        } else if (state is RejectedTabLoaded) {
          final List<Orders> orders = state.order;
          return state.order.isEmpty
              ? EmptyListView(name: 'reservations.rejected'.tr())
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
                                'reservations.myServiceName'.tr(),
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
                                'reservations.cost'.tr(),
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
                                'reservations.phoneNumber'.tr(),
                                style: context.textTheme.labelSmall!.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "0${orders[index].phoneNumber}",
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
        return Center(child: Text('common.noData'.tr()));
      },
    );
  }
}
