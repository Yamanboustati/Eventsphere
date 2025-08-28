import 'package:flutter/material.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../event_details/presentation/widgets/info_row_widget.dart';
import '../../../service/domain/entities/product.dart';

class VenueOneProductForm extends StatelessWidget {
  final Product product;
  final VoidCallback onProductAddTap;

  const VenueOneProductForm({
    super.key,
    required this.product,
    required this.onProductAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(),
          Container(
            height: 250,
            width: double.infinity,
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
                        width: double.infinity,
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
                                width: double.infinity,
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
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
          ),
          const SizedBox(height: 15),
          Center(
            child: Text(product.name, style: context.textTheme.headlineLarge),
          ),
          const SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: InfoRowWidget(
              icon: Icons.attach_money_rounded,
              text: product.price.toString(),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "About Event:",
            style: context.textTheme.headlineMedium?.copyWith(
              color: context.colors.onSecondaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.description ?? 'No description available.',
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colors.onSecondaryContainer.withAlpha(204),
            ),
          ),
          const SizedBox(height: 30),
          Center(
            child: SizedBox(
              height: 50,
              width: 200,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: ElevatedButton(
                  onPressed: onProductAddTap,
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      context.colors.primary,
                    ),
                  ),
                  child: Text(
                    "Add Venue",
                    style: context.textTheme.titleMedium!.copyWith(
                      color: context.colors.onPrimary,
                      fontWeight: FontWeight.normal,
                    ),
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
