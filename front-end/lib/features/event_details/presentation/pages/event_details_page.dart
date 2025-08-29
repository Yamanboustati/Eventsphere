import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/get_event_details.dart';

import '../bloc/event_details_bloc.dart';
import '../bloc/event_details_event.dart';
import '../bloc/event_details_state.dart';
import '../widgets/info_row_widget.dart';
import '../../../review/presentation/bloc/review_bloc.dart';

import 'event_tickets_page.dart';

class EventDetailsPage extends StatefulWidget {
  final int eventId;
  const EventDetailsPage({super.key, required this.eventId});

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  int _userRating = 0;
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<EventDetailsBloc>().add(
      FetchEventDetails(params: GetEventDetailsParams(eventId: widget.eventId)),
    );
    context.read<ReviewBloc>().add(
      LoadComments(type: 'event', id: widget.eventId),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'just now';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Event Details",
        onBackPressed: () => context.pop(true),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(
              Icons.bookmark_border,
              color: context.colors.onSecondaryContainer,
            ),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: context.colors.onSurface,
      body: MultiBlocListener(
        listeners: [
          BlocListener<ReviewBloc, ReviewState>(
            listener: (context, state) {
              if (state is ReviewAdded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Review submitted successfully!'),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                  ),
                );
                context.read<ReviewBloc>().add(
                  LoadComments(type: 'event', id: widget.eventId),
                );
              } else if (state is ReviewError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<EventDetailsBloc, EventDetailsState>(
          builder: (context, state) {
            if (state is EventDetailsLoading || state is EventDetailsInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is EventDetailsError) {
              return Center(child: Text(state.message));
            }
            if (state is EventDetailsLoaded) {
              final event = state.event;
              final confirmedTickets =
                  state.tickets
                      .where(
                        (ticket) =>
                            ticket.bookingStatus == 'confirmed' &&
                            ticket.isPaid == true,
                      )
                      .toList();

              return ListView(
                children: [
                  event.photo != null && event.photo!.isNotEmpty
                      ? ClipRRect(
                        child: Image.network(
                          event.photo!,
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: context.colors.tertiary,
                              child: Padding(
                                padding: EdgeInsets.all(50),
                                child: Image.asset(
                                  color: context.colors.primaryContainer,
                                  Res.logo(context),
                                  width: double.infinity,
                                  height: 150,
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
                          padding: EdgeInsets.all(50),
                          child: Image.asset(
                            color: context.colors.primaryContainer,
                            Res.logo(context),
                            width: double.infinity,
                            height: 150,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            event.title,
                            style: context.textTheme.titleLarge!.copyWith(
                              color: context.colors.onSecondaryContainer,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        InfoRowWidget(
                          icon: Icons.calendar_today_rounded,
                          text: DateFormat(
                            'yyyy-M-d \'at\' HH:mm',
                          ).format(event.startDatetime),
                        ),
                        InfoRowWidget(
                          icon: Icons.person_rounded,
                          text:
                              "${event.ownerFirstName} ${event.ownerLastName}",
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'About Event',
                          style: context.textTheme.headlineMedium?.copyWith(
                            color: context.colors.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.description ?? 'No description available.',
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: context.colors.onSecondaryContainer
                                .withAlpha(204),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              onPressed: () {
                                // TODO: Add to favorites
                              },
                              style: IconButton.styleFrom(
                                backgroundColor: context.colors.secondary,
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: Icon(
                                Icons.favorite_border,
                                color: context.colors.onSecondary,
                                size: 28,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) => EventTicketsPage(
                                          event: event,
                                          tickets: state.tickets,
                                        ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: context.colors.primary,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 50,
                                  vertical: 15,
                                ),
                                textStyle: context.textTheme.titleMedium,
                              ),
                              child: Text(
                                'Buy Ticket',
                                style: TextStyle(
                                  color: context.colors.onPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        // Rate this Event Section
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Rate this Event',
                                    style: context.textTheme.titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color:
                                              context
                                                  .colors
                                                  .onSecondaryContainer,
                                        ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: context.colors.primary.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    // child: Text(
                                    //   '4.8 (256 ratings)',
                                    //   style: context.textTheme.bodyMedium
                                    //       ?.copyWith(
                                    //         color: context.colors.primary,
                                    //         fontWeight: FontWeight.w600,
                                    //       ),
                                    // ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (confirmedTickets.isNotEmpty) ...[
                                Text(
                                  'Tap stars to rate',
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    ...List.generate(5, (index) {
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _userRating = index + 1;
                                          });
                                        },
                                        child: Icon(
                                          index < _userRating
                                              ? Icons.star
                                              : Icons.star_border,
                                          color: Colors.amber,
                                          size: 32,
                                        ),
                                      );
                                    }),
                                    const SizedBox(width: 16),
                                    // زر إرسال التقييم فقط
                                    ElevatedButton.icon(
                                      onPressed:
                                          _userRating > 0
                                              ? () {
                                                context.read<ReviewBloc>().add(
                                                  AddReview(
                                                    type: 'event',
                                                    id: widget.eventId,
                                                    rating: _userRating,
                                                    comment: null,
                                                  ),
                                                );
                                                setState(() {
                                                  _userRating = 0;
                                                });
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'Rating submitted successfully!',
                                                    ),
                                                    backgroundColor:
                                                        Colors.green,
                                                    duration: const Duration(
                                                      seconds: 2,
                                                    ),
                                                  ),
                                                );
                                              }
                                              : null,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: context.colors.primary,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      icon: Icon(
                                        Icons.star,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        'Rate',
                                        style: context.textTheme.bodySmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ] else ...[
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.orange.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.info_outline,
                                        color: Colors.orange,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          state.tickets.isNotEmpty
                                              ? 'Wait for ticket confirmation to review this event'
                                              : 'You must buy a ticket first to review this event',
                                          style: context.textTheme.bodyMedium
                                              ?.copyWith(
                                                color: Colors.orange[700],
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        if (confirmedTickets.isNotEmpty) ...[
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.grey.withOpacity(0.2),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Add Your Review',
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color:
                                            context.colors.onSecondaryContainer,
                                      ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'You can rate the event, add a comment, or both!',
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: _commentController,
                                        decoration: InputDecoration(
                                          hintText: 'Write a comment...',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 12,
                                              ),
                                        ),
                                        maxLines: 3,
                                        onChanged: (text) {
                                          setState(() {
                                            // Trigger rebuild to update button state
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    // زر إرسال التعليق فقط
                                    ElevatedButton.icon(
                                      onPressed:
                                          _commentController.text.isNotEmpty
                                              ? () {
                                                context.read<ReviewBloc>().add(
                                                  AddReview(
                                                    type: 'event',
                                                    id: widget.eventId,
                                                    rating: null,
                                                    comment:
                                                        _commentController.text,
                                                  ),
                                                );
                                                _commentController.clear();
                                                setState(() {
                                                  _userRating = 0;
                                                });
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'Comment submitted successfully!',
                                                    ),
                                                    backgroundColor:
                                                        Colors.green,
                                                    duration: const Duration(
                                                      seconds: 2,
                                                    ),
                                                  ),
                                                );
                                              }
                                              : null,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            context.colors.secondary,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      icon: Icon(
                                        Icons.send,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        'Send',
                                        style: context.textTheme.bodySmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                // زر إرسال التقييم والتعليق معاً
                                if (_userRating > 0 &&
                                    _commentController.text.isNotEmpty) ...[
                                  const SizedBox(height: 16),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        context.read<ReviewBloc>().add(
                                          AddReview(
                                            type: 'event',
                                            id: widget.eventId,
                                            rating: _userRating,
                                            comment: _commentController.text,
                                          ),
                                        );
                                        _commentController.clear();
                                        setState(() {
                                          _userRating = 0;
                                        });
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Review with rating and comment submitted successfully!',
                                            ),
                                            backgroundColor: Colors.green,
                                            duration: const Duration(
                                              seconds: 2,
                                            ),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: context.colors.primary,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24,
                                          vertical: 16,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      icon: Icon(
                                        Icons.star_rate,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        'Submit Full Review',
                                        style: context.textTheme.bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                        // Reviews Section
                        BlocBuilder<ReviewBloc, ReviewState>(
                          builder: (context, reviewState) {
                            if (reviewState is ReviewLoading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            } else if (reviewState is ReviewLoaded) {
                              if (reviewState.comments.isEmpty) {
                                return Center(
                                  child: Text(
                                    'No comments yet',
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(color: Colors.grey[600]),
                                  ),
                                );
                              }
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Comments',
                                        style: context.textTheme.titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      Text(
                                        '${reviewState.comments.length} comments',
                                        style: context.textTheme.bodyMedium
                                            ?.copyWith(color: Colors.grey[600]),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  ...reviewState.comments.map((comment) {
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.1),
                                            spreadRadius: 1,
                                            blurRadius: 3,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              // User Avatar
                                              CircleAvatar(
                                                radius: 20,
                                                backgroundColor: context
                                                    .colors
                                                    .primary
                                                    .withOpacity(0.1),
                                                child:
                                                    comment.userPhoto != null &&
                                                            comment
                                                                .userPhoto!
                                                                .isNotEmpty
                                                        ? ClipOval(
                                                          child: Image.network(
                                                            comment.userPhoto!,
                                                            width: 40,
                                                            height: 40,
                                                            fit: BoxFit.cover,
                                                            errorBuilder: (
                                                              context,
                                                              error,
                                                              stackTrace,
                                                            ) {
                                                              return Icon(
                                                                Icons.person,
                                                                color:
                                                                    context
                                                                        .colors
                                                                        .primary,
                                                                size: 20,
                                                              );
                                                            },
                                                          ),
                                                        )
                                                        : Icon(
                                                          Icons.person,
                                                          color:
                                                              context
                                                                  .colors
                                                                  .primary,
                                                          size: 20,
                                                        ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      comment?.userName ??
                                                          'Unknown User',
                                                      style: context
                                                          .textTheme
                                                          .titleSmall
                                                          ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color:
                                                                context
                                                                    .colors
                                                                    .onSecondaryContainer,
                                                          ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      _getTimeAgo(
                                                        comment?.createdAt ??
                                                            DateTime.now(),
                                                      ),
                                                      style: context
                                                          .textTheme
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color:
                                                                Colors
                                                                    .grey[600],
                                                            fontSize: 12,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              // Rating Stars
                                              if (comment != null &&
                                                  comment.rating != null &&
                                                  comment.rating! > 0)
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: List.generate(5, (
                                                    index,
                                                  ) {
                                                    return Icon(
                                                      index < comment.rating!
                                                          ? Icons.star
                                                          : Icons.star_border,
                                                      color: Colors.amber,
                                                      size: 16,
                                                    );
                                                  }),
                                                ),
                                            ],
                                          ),
                                          if (comment != null &&
                                              comment.comment != null &&
                                              comment.comment!.isNotEmpty) ...[
                                            const SizedBox(height: 12),
                                            Text(
                                              comment.comment!,
                                              style: context
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color:
                                                        context
                                                            .colors
                                                            .onSecondaryContainer,
                                                    height: 1.4,
                                                  ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ],
                              );
                            } else if (reviewState is ReviewError) {
                              return Center(
                                child: Text(
                                  reviewState.message,
                                  style: TextStyle(color: Colors.red),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
