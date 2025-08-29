part of 'review_bloc.dart';

abstract class ReviewState extends Equatable {
  const ReviewState();

  @override
  List<Object?> get props => [];
}

class ReviewInitial extends ReviewState {}

class ReviewLoading extends ReviewState {}

class ReviewLoaded extends ReviewState {
  final List<ReviewEntity> comments;

  const ReviewLoaded(this.comments);

  @override
  List<Object?> get props => [comments];
}

class ReviewAdded extends ReviewState {
  final ReviewEntity review;

  const ReviewAdded(this.review);

  @override
  List<Object?> get props => [review];
}

class ReplyAdded extends ReviewState {
  final ReviewEntity reply;

  const ReplyAdded(this.reply);

  @override
  List<Object?> get props => [reply];
}

class RepliesLoaded extends ReviewState {
  final List<ReviewEntity> replies;

  const RepliesLoaded(this.replies);

  @override
  List<Object?> get props => [replies];
}

class ReplyEdited extends ReviewState {
  final ReviewEntity reply;

  const ReplyEdited(this.reply);

  @override
  List<Object?> get props => [reply];
}

class ReplyDeleted extends ReviewState {
  final int replyId;

  const ReplyDeleted(this.replyId);

  @override
  List<Object?> get props => [replyId];
}

class ReviewPartDeleted extends ReviewState {
  final ReviewEntity? review;

  const ReviewPartDeleted(this.review);

  @override
  List<Object?> get props => [review];
}

class ReviewError extends ReviewState {
  final String message;

  const ReviewError(this.message);

  @override
  List<Object?> get props => [message];
}
