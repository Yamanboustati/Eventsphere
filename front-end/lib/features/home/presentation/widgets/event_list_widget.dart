import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ad.dart';
import '../../domain/entities/event_category.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import 'ad_card_widget.dart';
import 'event_cart_widget.dart';

class EventListWidget extends StatefulWidget {
  final List<Event> events;
  final List<EventCategory> categories;
  final List<Ad> ads;
  final int? selectedCategoryId;
  final bool isFiltering;

  const EventListWidget({
    super.key,
    required this.events,
    required this.categories,
    required this.ads,
    this.selectedCategoryId,
    required this.isFiltering,
  });

  @override
  State<EventListWidget> createState() => _EventListWidgetState();
}

class _EventListWidgetState extends State<EventListWidget> {
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Ads Section
        if (widget.ads.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 200,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: widget.ads.length,
                      itemBuilder: (context, index) {
                        return AdCardWidget(ad: widget.ads[index]);
                      },
                    ),
                  ),
                  if (widget.ads.length > 1) ...[
                    const SizedBox(height: 12),
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: widget.ads.length,
                      effect: WormEffect(
                        dotHeight: 8,
                        dotWidth: 8,
                        activeDotColor: context.colors.primary,
                        dotColor: context.colors.tertiary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

        // Filter Chips
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16.0,
              top: 24,
              right: 16.0,
              bottom: 8,
            ),
            child: SizedBox(
              height: 35,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.categories.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    final isSelected = widget.selectedCategoryId == null;
                    return _buildFilterChip(
                      context,
                      label: "All",
                      isSelected: isSelected,
                      onTap: () {
                        context.read<HomeBloc>().add(ClearCategoryFilter());
                      },
                    );
                  }
                  final category = widget.categories[index - 1];
                  final isSelected = widget.selectedCategoryId == category.id;
                  return _buildFilterChip(
                    context,
                    label: category.name,
                    isSelected: isSelected,
                    onTap: () {
                      context.read<HomeBloc>().add(
                        FilterEventsByCategory(category.id),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),

        // Events List
        if (widget.isFiltering)
          const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          )
        else if (widget.events.isEmpty && widget.categories.isNotEmpty)
          const SliverFillRemaining(child: EmptyListView(name: "Events"))
        else if (widget.events.isEmpty && widget.categories.isEmpty)
          const SliverFillRemaining(child: EmptyListView(name: "Events"))
        else
          SliverList.builder(
            itemCount: widget.events.length,
            itemBuilder: (context, index) {
              return EventCardWidget(event: widget.events[index]);
            },
          ),
      ],
    );
  }

  Widget _buildFilterChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ActionChip(
        label: Text(label),
        onPressed: onTap,
        backgroundColor:
            isSelected ? context.colors.primary : context.colors.tertiary,
        labelStyle: context.textTheme.bodyMedium?.copyWith(
          color:
              isSelected
                  ? context.colors.onPrimary
                  : context.colors.onSecondaryContainer,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }
}
