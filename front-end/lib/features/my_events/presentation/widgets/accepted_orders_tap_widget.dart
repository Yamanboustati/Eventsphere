import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/domain/entities/orders.dart';
import '../bloc/my_order_bloc.dart';
import '../bloc/my_order_state.dart';

class AcceptedOrdersTapWidget extends StatelessWidget {
  const AcceptedOrdersTapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyOrdersBloc, MyOrdersState>(
      listener: (context, state) {
        if (state is MyOrdersError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is MyOrdersInitial || state is MyOrdersLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AcceptedTabLoaded) {
          final List<Orders> orders = state.order;
          return state.order.isEmpty
              ? EmptyListView(name: "Accepted Orders")
              : ListView.separated(
                padding: EdgeInsets.all(20),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: context.colors.onSurface,
                      boxShadow: [
                        BoxShadow(
                          color: context.colors.primaryContainer,
                          offset: Offset(1, 1),
                          blurRadius: 5,
                        ),
                        BoxShadow(
                          color: context.colors.primaryContainer,
                          offset: Offset(-1, -1),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 150,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: context.colors.tertiary,
                          ),
                          child:
                              orders[index].photo != null &&
                                      orders[index].photo!.isNotEmpty
                                  ? ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.network(
                                      orders[index].photo!,
                                      width: 150,
                                      height: 150,
                                      fit: BoxFit.cover,
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            color: context.colors.tertiary,
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(50),
                                            child: Image.asset(
                                              color:
                                                  context
                                                      .colors
                                                      .primaryContainer,
                                              Res.logo(context),
                                              width: 150,
                                              height: 150,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                  : Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: context.colors.tertiary,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(50),
                                      child: Image.asset(
                                        color: context.colors.primaryContainer,
                                        Res.logo(context),
                                        width: 150,
                                        height: 150,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                        ),
                        SizedBox(width: 10),
                        SizedBox(
                          height: 130,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                orders[index].serviceName,
                                style: context.textTheme.labelSmall,
                              ),
                              Text(
                                "${orders[index].cost.toString()} \$",
                                style: context.textTheme.labelSmall,
                              ),
                              Text(
                                "+963${orders[index].phoneNumber}",
                                style: context.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 30),
              );
        } else if (state is MyOrdersError) {
          return Center(child: Text(state.message));
        }
        return const Center(child: Text(""));
      },
    );
  }
}
