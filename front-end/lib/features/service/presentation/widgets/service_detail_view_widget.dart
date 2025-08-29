import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/service.dart';
import '../../domain/usecases/delete_service.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_event.dart';
import '../pages/edit_service_page.dart';
import '../pages/my_products_page.dart';

class ServiceDetailViewWidget extends StatelessWidget {
  final Service service;
  final VoidCallback onEdited;

  const ServiceDetailViewWidget({
    super.key,
    required this.service,
    required this.onEdited,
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
                service.photo != null && service.photo!.isNotEmpty
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        service.photo!,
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
          Text(service.name, style: context.textTheme.headlineLarge),
          Spacer(),
          _buildActionButton(
            context,
            text: "Edit Service",
            color: context.colors.primary,
            textColor: context.colors.onPrimary,
            onPressed: () async {
              final result = await context.push(
                EditServicePage(serviceId: service.id),
              );
              if (result == true) {
                onEdited();
              }
            },
          ),
          const SizedBox(height: 23),
          _buildActionButton(
            context,
            text: "Service Products",
            color: context.colors.primary,
            textColor: context.colors.onPrimary,
            onPressed: () async {
              final result = await context.push(
                MyProductsPage(serviceId: service.id),
              );
              if (result == true) {
                onEdited();
              }
            },
          ),
          const SizedBox(height: 23),
          _buildActionButton(
            context,
            text: "Delete Service",
            color: context.colors.error,
            textColor: context.colors.onError,
            onPressed: () {
              final params = DeleteServiceParams(serviceId: service.id);
              context.read<ServiceDetailsBloc>().add(
                DeleteServiceEvent(params: params),
              );
            },
          ),
          Spacer(),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String text,
    required Color color,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 50,
      width: 200,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(backgroundColor: WidgetStateProperty.all(color)),
        child: Text(
          text,
          style: context.textTheme.titleMedium!.copyWith(
            color: textColor,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
