import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final int id;
  final int userId;
  final int? parentId;
  final String? comment;
  final int? rating;
  final String reviewableType;
  final int reviewableId;
  final String userName;
  final String? userPhoto;
  final DateTime createdAt;
  final List<ReviewEntity> replies;

  const ReviewEntity({
    required this.id,
    required this.userId,
    this.parentId,
    this.comment,
    this.rating,
    required this.reviewableType,
    required this.reviewableId,
    required this.userName,
    this.userPhoto,
    required this.createdAt,
    this.replies = const [],
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    parentId,
    comment,
    rating,
    reviewableType,
    reviewableId,
    userName,
    userPhoto,
    createdAt,
    replies,
  ];
}
