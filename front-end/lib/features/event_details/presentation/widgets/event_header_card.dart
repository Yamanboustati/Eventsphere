import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../my_events/domain/entities/event.dart';

class EventHeaderCard extends StatelessWidget {
  final Event event;

  const EventHeaderCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildEventCard(context),
        _buildDecorativeCircles1(context),
        _buildDecorativeCircles2(context),
      ],
    );
  }

  Widget _buildEventCard(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: context.colors.tertiary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [_buildEventImage(context), _buildEventInfoOverlay(context)],
      ),
    );
  }

  Widget _buildEventImage(BuildContext context) {
    if (event.photo != null && event.photo!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          event.photo!,
          width: double.infinity,
          height: 180,
          fit: BoxFit.cover,
          errorBuilder:
              (context, error, stackTrace) => _buildPlaceholderImage(context),
        ),
      );
    }
    return _buildPlaceholderImage(context);
  }

  Widget _buildPlaceholderImage(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: context.colors.tertiary,
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Image.asset(
          color: context.colors.primaryContainer,
          Res.logo(context),
          width: double.infinity,
          height: 120,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildEventInfoOverlay(BuildContext context) {
    return Positioned(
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                event.title,
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colors.onTertiary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat.yMMMEd().format(event.startDatetime),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.onTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDecorativeCircles1(BuildContext context) {
    return Positioned(
      left: -75,
      top: 33,
      child: CircleAvatar(
        radius: 60,
        backgroundColor: context.colors.onSurface,
      ),
    );
  }

  Widget _buildDecorativeCircles2(BuildContext context) {
    return Positioned(
      right: -75,
      top: 33,
      child: CircleAvatar(
        radius: 60,
        backgroundColor: context.colors.onSurface,
      ),
    );
  }
}
