import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../domain/entities/review_entity.dart';

class CommentItemWidget extends StatefulWidget {
  final ReviewEntity comment;
  final Function(String)? onAddReply;
  final Function(int, String) onEditReply;
  final Function(int) onDeleteReply;
  final Function(int, String) onDeleteReviewPart;
  final bool canReply;

  const CommentItemWidget({
    super.key,
    required this.comment,
    this.onAddReply,
    required this.onEditReply,
    required this.onDeleteReply,
    required this.onDeleteReviewPart,
    this.canReply = false,
  });

  @override
  State<CommentItemWidget> createState() => _CommentItemWidgetState();
}

class _CommentItemWidgetState extends State<CommentItemWidget> {
  bool _showReplyInput = false;
  bool _isEditing = false;
  final TextEditingController _replyController = TextEditingController();
  final TextEditingController _editController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _editController.text = widget.comment.comment ?? '';
  }

  @override
  void dispose() {
    _replyController.dispose();
    _editController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage:
                      widget.comment.userPhoto != null
                          ? NetworkImage(widget.comment.userPhoto!)
                          : null,
                  child:
                      widget.comment.userPhoto == null
                          ? Text(
                            widget.comment.userName[0].toUpperCase(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          )
                          : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.comment.userName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        _getTimeAgo(widget.comment.createdAt),
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
                if (widget.comment.rating != null)
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Text(
                        '${widget.comment.rating}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (_isEditing)
              Column(
                children: [
                  TextField(
                    controller: _editController,
                    decoration: InputDecoration(
                      hintText: 'reviews.editComment'.tr(),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _isEditing = false;
                            _editController.text = widget.comment.comment ?? '';
                          });
                        },
                        child: Text('common.cancel'.tr()),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          if (_editController.text.trim().isNotEmpty) {
                            widget.onEditReply(
                              widget.comment.id,
                              _editController.text.trim(),
                            );
                            setState(() {
                              _isEditing = false;
                            });
                          }
                        },
                        child: Text('common.save'.tr()),
                      ),
                    ],
                  ),
                ],
              )
            else
              Text(
                widget.comment.comment ?? '',
                style: const TextStyle(fontSize: 16),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (widget.onAddReply != null)
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _showReplyInput = !_showReplyInput;
                        if (!_showReplyInput) {
                          _replyController.clear();
                        }
                      });
                    },
                    icon: Icon(Icons.reply, size: 16),
                    label: Text('reviews.reply'.tr()),
                  ),
                const Spacer(),
                if (widget.comment.comment != null)
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        setState(() {
                          _isEditing = true;
                        });
                      } else if (value == 'delete') {
                        widget.onDeleteReviewPart(widget.comment.id, 'comment');
                      }
                    },
                    itemBuilder:
                        (context) => [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('common.edit'.tr()),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('common.delete'.tr()),
                          ),
                        ],
                  ),
              ],
            ),
            if (_showReplyInput) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _replyController,
                      decoration: InputDecoration(
                        hintText: 'reviews.writeReply'.tr(),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      maxLines: 2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      if (_replyController.text.trim().isNotEmpty) {
                        widget.onAddReply!(_replyController.text.trim());
                        _replyController.clear();
                        setState(() {
                          _showReplyInput = false;
                        });
                      }
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    ),
                    icon: const Icon(Icons.send, size: 16),
                  ),
                ],
              ),
            ],
            if (widget.comment.replies.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              ...widget.comment.replies.map(
                (reply) => Padding(
                  padding: const EdgeInsets.only(left: 32),
                  child: _buildReplyItem(reply),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildReplyItem(ReviewEntity reply) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundImage:
              reply.userPhoto != null ? NetworkImage(reply.userPhoto!) : null,
          child:
              reply.userPhoto == null
                  ? Text(
                    reply.userName[0].toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  )
                  : null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    reply.userName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _getTimeAgo(reply.createdAt),
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(reply.comment ?? '', style: const TextStyle(fontSize: 14)),
            ],
          ),
        ),
        PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              _editReply(reply);
            } else if (value == 'delete') {
              widget.onDeleteReply(reply.id);
            }
          },
          itemBuilder:
              (context) => [
                PopupMenuItem(value: 'edit', child: Text('common.edit'.tr())),
                PopupMenuItem(
                  value: 'delete',
                  child: Text('common.delete'.tr()),
                ),
              ],
        ),
      ],
    );
  }

  void _editReply(ReviewEntity reply) {
    final controller = TextEditingController(text: reply.comment);
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('reviews.editReply'.tr()),
            content: TextField(
              controller: controller,
              decoration: InputDecoration(hintText: 'reviews.editReply'.tr()),
              maxLines: 3,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('common.cancel'.tr()),
              ),
              ElevatedButton(
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    widget.onEditReply(reply.id, controller.text.trim());
                    Navigator.pop(context);
                  }
                },
                child: Text('common.save'.tr()),
              ),
            ],
          ),
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ${'reviews.ago'.tr()}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ${'reviews.ago'.tr()}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ${'reviews.ago'.tr()}';
    } else {
      return '${'reviews.justNow'.tr()}';
    }
  }
}
