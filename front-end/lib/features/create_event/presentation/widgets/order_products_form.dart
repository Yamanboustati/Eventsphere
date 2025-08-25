import 'package:flutter/material.dart';

import '../../../../core/constants/res.dart';
import '../../domain/usecases/create_order.dart';
import '../../../service/domain/entities/product.dart';

import '../../../../core/util/app_context.dart';

class OrderProductsForm extends StatefulWidget {
  final List<Product> products;
  final int serviceId;
  final int eventId;
  final Function(CreateOrderParams params) onOrderSubmit;

  const OrderProductsForm({
    super.key,
    required this.products,
    required this.serviceId,
    required this.eventId,
    required this.onOrderSubmit,
  });

  @override
  State<OrderProductsForm> createState() => _OrderProductsFormState();
}

class _OrderProductsFormState extends State<OrderProductsForm> {
  late List<int> selectedQuantities;

  @override
  void initState() {
    super.initState();
    selectedQuantities = List.filled(widget.products.length, 0);
  }

  @override
  Widget build(BuildContext context) {
    final totalItems = selectedQuantities.fold(0, (sum, qty) => sum + qty);
    final estimatedTotal = List.generate(
      widget.products.length,
      (i) => widget.products[i].price * selectedQuantities[i],
    ).fold(0.0, (sum, e) => sum + e);

    return Padding(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: widget.products.length,
              itemBuilder: (BuildContext context, int index) {
                final product = widget.products[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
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
                      color: context.colors.onSurface,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: context.colors.tertiary,
                            ),
                            child:
                                product.photo != null &&
                                        product.photo!.isNotEmpty
                                    ? ClipRRect(
                                      child: Image.network(
                                        product.photo!,
                                        width: 80,
                                        height: 80,
                                        fit: BoxFit.cover,
                                        errorBuilder: (
                                          context,
                                          error,
                                          stackTrace,
                                        ) {
                                          return Container(
                                            color: context.colors.tertiary,
                                            child: Padding(
                                              padding: EdgeInsets.all(15),
                                              child: Image.asset(
                                                color:
                                                    context
                                                        .colors
                                                        .primaryContainer,
                                                Res.logo(context),
                                                width: 50,
                                                height: 50,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                    : Container(
                                      color: context.colors.tertiary,
                                      child: Padding(
                                        padding: EdgeInsets.all(10),
                                        child: Image.asset(
                                          color:
                                              context.colors.primaryContainer,
                                          Res.logo(context),
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: context.textTheme.titleLarge!.copyWith(
                                    color: context.colors.onSecondaryContainer,
                                    fontSize: 17,
                                  ),
                                ),
                                Text(
                                  "${product.price.toString()} \$",
                                  style: context.textTheme.titleLarge!.copyWith(
                                    color: context.colors.onSecondary,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                color: context.colors.onSecondary,
                                onPressed: () {
                                  setState(() {
                                    if (selectedQuantities[index] > 0) {
                                      selectedQuantities[index]--;
                                    }
                                  });
                                },
                              ),
                              Text(
                                selectedQuantities[index].toString(),
                                style: context.textTheme.titleMedium?.copyWith(
                                  color: context.colors.onSecondaryContainer,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add),
                                color: context.colors.onSecondary,
                                onPressed: () {
                                  setState(() {
                                    selectedQuantities[index]++;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            height: 170,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: context.colors.primaryContainer,
                  offset: Offset(-2, -2),
                  blurRadius: 7,
                ),
              ],
              color: context.colors.onSurface,
            ),

            child: Column(
              children: [
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4.0,
                    horizontal: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Items:",
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSecondaryContainer.withAlpha(
                            204,
                          ),
                        ),
                      ),
                      Text(
                        '$totalItems',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSecondaryContainer.withAlpha(
                            204,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4.0,
                    horizontal: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Estimated total:",
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSecondaryContainer.withAlpha(
                            204,
                          ),
                        ),
                      ),
                      Text(
                        "\$${estimatedTotal.toStringAsFixed(2)}",
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSecondaryContainer.withAlpha(
                            204,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    final List<OrderParam> orderParams = [];
                    for (int i = 0; i < widget.products.length; i++) {
                      if (selectedQuantities[i] > 0) {
                        orderParams.add(
                          OrderParam(
                            orderId: int.tryParse(widget.products[i].id)!,
                            quantity: selectedQuantities[i],
                          ),
                        );
                      }
                    }
                    if (orderParams.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select at least one product'),
                        ),
                      );
                      return;
                    }
                    final params = CreateOrderParams(
                      serviceId: widget.serviceId,
                      eventId: widget.eventId,
                      products: orderParams,
                    );
                    widget.onOrderSubmit(params);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                  ),
                  child: Text(
                    'Complete Order',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colors.onPrimary,
                    ),
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
          // const SizedBox(height: 60),
        ],
      ),
    );
  }
}
