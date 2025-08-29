import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/review_entity.dart';
import 'comment_item_widget.dart';

class CommentsSectionWidget extends StatefulWidget {
  final List<ReviewEntity> comments;
  final Function(String) onAddComment;
  final Function(int, String) onAddReply;
  final Function(int, String) onEditReply;
  final Function(int) onDeleteReply;
  final Function(int, String) onDeleteReviewPart;
  final bool canAddComment;
  final bool canReply;

  const CommentsSectionWidget({
    super.key,
    required this.comments,
    required this.onAddComment,
    required this.onAddReply,
    required this.onEditReply,
    required this.onDeleteReply,
    required this.onDeleteReviewPart,
    this.canAddComment = false,
    this.canReply = false,
  });

  @override
  State<CommentsSectionWidget> createState() => _CommentsSectionWidgetState();
}

class _CommentsSectionWidgetState extends State<CommentsSectionWidget> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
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
              'reviews.comments'.tr(),
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              '${widget.comments.length} ${'reviews.comment'.tr()}',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (widget.canAddComment) ...[
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _commentController,
                  decoration: InputDecoration(
                    hintText: 'reviews.writeComment'.tr(),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  maxLines: 3,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  if (_commentController.text.trim().isNotEmpty) {
                    widget.onAddComment(_commentController.text.trim());
                    _commentController.clear();
                  }
                },
                style: IconButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  padding: const EdgeInsets.all(12),
                ),
                icon: const Icon(Icons.send),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        if (widget.comments.isEmpty)
          Center(
            child: Text(
              'reviews.noCommentsYet'.tr(),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.comments.length,
            itemBuilder: (context, index) {
              final comment = widget.comments[index];
              return CommentItemWidget(
                comment: comment,
                onAddReply:
                    widget.canReply
                        ? (replyText) =>
                            widget.onAddReply(comment.id, replyText)
                        : null,
                onEditReply: widget.onEditReply,
                onDeleteReply: widget.onDeleteReply,
                onDeleteReviewPart: widget.onDeleteReviewPart,
                canReply: widget.canReply,
              );
            },
          ),
      ],
    );
  }
}
