import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class RatingWidget extends StatefulWidget {
  final double currentRating;
  final int totalRatings;
  final Function(int) onRatingChanged;
  final bool isEditable;

  const RatingWidget({
    super.key,
    required this.currentRating,
    required this.totalRatings,
    required this.onRatingChanged,
    this.isEditable = false,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  late double _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.currentRating;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'reviews.rateThisEvent'.tr(),
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              '${_rating.toStringAsFixed(1)} (${widget.totalRatings} ${'reviews.ratings'.tr()})',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(5, (index) {
            return GestureDetector(
              onTap:
                  widget.isEditable
                      ? () {
                        setState(() {
                          _rating = index + 1.0;
                        });
                        widget.onRatingChanged(_rating.toInt());
                      }
                      : null,
              child: Icon(
                index < _rating.floor()
                    ? Icons.star
                    : index < _rating
                    ? Icons.star_half
                    : Icons.star_border,
                color: Colors.amber,
                size: 32,
              ),
            );
          }),
        ),
      ],
    );
  }
}
