part of 'review_bloc.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

class LoadComments extends ReviewEvent {
  final String? type;
  final int? id;

  const LoadComments({this.type, this.id});

  @override
  List<Object?> get props => [type, id];
}

class AddReview extends ReviewEvent {
  final String type;
  final int id;
  final int? rating;
  final String? comment;

  const AddReview({
    required this.type,
    required this.id,
    this.rating,
    this.comment,
  });

  @override
  List<Object?> get props => [type, id, rating, comment];
}

class AddReply extends ReviewEvent {
  final String type;
  final int id;
  final int reviewId;
  final String comment;

  const AddReply({
    required this.type,
    required this.id,
    required this.reviewId,
    required this.comment,
  });

  @override
  List<Object?> get props => [type, id, reviewId, comment];
}

class LoadReplies extends ReviewEvent {
  final int reviewId;

  const LoadReplies(this.reviewId);

  @override
  List<Object?> get props => [reviewId];
}

class EditReply extends ReviewEvent {
  final int replyId;
  final String comment;

  const EditReply({required this.replyId, required this.comment});

  @override
  List<Object?> get props => [replyId, comment];
}

class DeleteReply extends ReviewEvent {
  final int replyId;

  const DeleteReply(this.replyId);

  @override
  List<Object?> get props => [replyId];
}

class DeleteReviewPart extends ReviewEvent {
  final String type;
  final int id;
  final String target;

  const DeleteReviewPart({
    required this.type,
    required this.id,
    required this.target,
  });

  @override
  List<Object?> get props => [type, id, target];
}
