import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../event_details/presentation/pages/event_details_page.dart';
import '../../domain/entities/event_favorite.dart';
import '../../domain/entities/favorite.dart';

class FavoriteListItemWidget extends StatelessWidget {
  final Favorite favorite;
  final VoidCallback onRemove;

  const FavoriteListItemWidget({
    super.key,
    required this.favorite,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final item = favorite.item;
    final imageUrl = item.imageUrl;

    String subtitle = '';
    if (item is EventFavorite) {
      subtitle = DateFormat.yMMMMd().format(item.startDatetime);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      child: InkWell(
        onTap:
            item is EventFavorite
                ? () => context.push(EventDetailsPage(eventId: item.id))
                : () {},
        child: Stack(
          children: [
            Container(
              height: 210,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: context.colors.tertiary,
              ),
              child:
                  imageUrl != null && imageUrl.isNotEmpty
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          imageUrl,
                          width: double.infinity,
                          height: 210,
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
                                  height: 210,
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
                            height: 210,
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
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: context.colors.onTertiary,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      if (subtitle.isNotEmpty) ...[
                        Text(
                          subtitle,
                          style: context.textTheme.titleSmall?.copyWith(
                            color: context.colors.onTertiary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: Icon(
                  Icons.favorite,
                  color: context.colors.error,
                  size: 30,
                ),
                onPressed: onRemove,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
