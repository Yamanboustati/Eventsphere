import 'package:flutter/material.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/product.dart';

class ProductDetailsForm extends StatelessWidget {
  final Product product;
  final Function(String serviceId, String productId) onEditPressed;
  final Function(String serviceId, String productId) onDeletePressed;

  const ProductDetailsForm({
    super.key,
    required this.product,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Spacer(),
          Container(
            height: 250,
            width: 340,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: context.colors.tertiary,
            ),
            child:
                product.photo != null && product.photo!.isNotEmpty
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        product.photo!,
                        width: 340,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: context.colors.tertiary,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(50),
                              child: Image.asset(
                                color: context.colors.primaryContainer,
                                Res.logo(context),
                                width: 340,
                                height: 250,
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
                          width: 340,
                          height: 250,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
          ),
          const SizedBox(height: 15),
          Text(product.name, style: context.textTheme.headlineLarge),
          Spacer(),
          SizedBox(
            height: 50,
            width: 200,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: ElevatedButton(
                onPressed: () => onEditPressed(product.serviceId, product.id),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    context.colors.primary,
                  ),
                ),
                child: Text(
                  "Edit Product",
                  style: context.textTheme.titleMedium!.copyWith(
                    color: context.colors.onPrimary,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 23),
          SizedBox(
            height: 50,
            width: 200,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: ElevatedButton(
                onPressed: () => onDeletePressed(product.serviceId, product.id),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    context.colors.error,
                  ),
                ),
                child: Text(
                  "Delete Product",
                  style: context.textTheme.titleMedium!.copyWith(
                    color: context.colors.onError,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
