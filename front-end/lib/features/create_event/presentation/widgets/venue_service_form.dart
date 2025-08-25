import 'package:flutter/material.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../service/domain/entities/service.dart';

class VenueServiceForm extends StatelessWidget {
  final List<Service> services;
  final Function(String serviceId) onServiceTap;

  const VenueServiceForm({
    super.key,
    required this.services,
    required this.onServiceTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(26),
      child: Column(
        children: [
          Text(
            "Now please choose the service creator you want to choose a venue:",
            style: context.textTheme.labelSmall!.copyWith(fontSize: 15),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: services.length,
              itemBuilder: (context, index) {
                final service = services[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                  child: InkWell(
                    onTap: () => onServiceTap(service.id),
                    child: Stack(
                      children: [
                        Container(
                          height: 200,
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
                                service.name,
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
