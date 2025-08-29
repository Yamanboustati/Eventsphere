import '../../domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.userId,
    super.parentId,
    super.comment,
    super.rating,
    required super.reviewableType,
    required super.reviewableId,
    required super.userName,
    super.userPhoto,
    required super.createdAt,
    super.replies,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      userId: json['user_id'],
      parentId: json['parent_id'],
      comment: json['comment'],
      rating: json['rating'],
      reviewableType: json['reviewable_type'],
      reviewableId: json['reviewable_id'],
      userName:
          json['user'] != null
              ? json['user']['name'] ?? 'Unknown User'
              : 'Unknown User',
      userPhoto: json['user'] != null ? json['user']['photo'] : null,
      createdAt: DateTime.parse(json['created_at']),
      replies:
          json['replies'] != null
              ? (json['replies'] as List)
                  .map((reply) => ReviewModel.fromJson(reply))
                  .toList()
              : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'parent_id': parentId,
      'comment': comment,
      'rating': rating,
      'reviewable_type': reviewableType,
      'reviewable_id': reviewableId,
      'user': {'name': userName, 'photo': userPhoto},
      'created_at': createdAt.toIso8601String(),
      'replies':
          replies.map((reply) => (reply as ReviewModel).toJson()).toList(),
    };
  }
}
