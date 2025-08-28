import 'package:flutter/material.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/domain/entities/product.dart';

class VenueProductForm extends StatelessWidget {
  final List<Product> products;
  final Function(String productId) onProductTap;

  const VenueProductForm({
    super.key,
    required this.products,
    required this.onProductTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(26),
      child: Column(
        children: [
          Text(
            "Now please choose the venue you want:",
            style: context.textTheme.labelSmall!.copyWith(fontSize: 15),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                  child: InkWell(
                    onTap: () => onProductTap(product.id),
                    child: Stack(
                      children: [
                        Container(
                          height: 200,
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
                                      height: 200,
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
                                              width: 340,
                                              height: 200,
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
                                        height: 200,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 200 / 3,
                            decoration: BoxDecoration(
                              color: context.colors.primaryContainer,
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                product.name,
                                style: context.textTheme.titleLarge!.copyWith(
                                  color: context.colors.onTertiary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
