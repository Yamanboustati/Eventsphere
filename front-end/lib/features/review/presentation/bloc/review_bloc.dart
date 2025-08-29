import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/usecases/get_comments_usecase.dart';
import '../../domain/usecases/add_review_usecase.dart';
import '../../domain/usecases/add_reply_usecase.dart';
import '../../domain/usecases/get_replies_usecase.dart';
import '../../domain/usecases/edit_reply_usecase.dart';
import '../../domain/usecases/delete_reply_usecase.dart';
import '../../domain/usecases/delete_review_part_usecase.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final GetCommentsUseCase getComments;
  final AddReviewUseCase addReview;
  final AddReplyUseCase addReply;
  final GetRepliesUseCase getReplies;
  final EditReplyUseCase editReply;
  final DeleteReplyUseCase deleteReply;
  final DeleteReviewPartUseCase deleteReviewPart;

  ReviewBloc({
    required this.getComments,
    required this.addReview,
    required this.addReply,
    required this.getReplies,
    required this.editReply,
    required this.deleteReply,
    required this.deleteReviewPart,
  }) : super(ReviewInitial()) {
    on<LoadComments>(_onLoadComments);
    on<AddReview>(_onAddReview);
    on<AddReply>(_onAddReply);
    on<LoadReplies>(_onLoadReplies);
    on<EditReply>(_onEditReply);
    on<DeleteReply>(_onDeleteReply);
    on<DeleteReviewPart>(_onDeleteReviewPart);
  }

  Future<void> _onLoadComments(
    LoadComments event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await getComments(
      params: GetCommentsParams(type: event.type, id: event.id),
    );
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (comments) => emit(ReviewLoaded(comments)),
    );
  }

  Future<void> _onAddReview(AddReview event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    final result = await addReview(
      params: AddReviewParams(
        type: event.type,
        id: event.id,
        rating: event.rating,
        comment: event.comment,
      ),
    );
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (review) => emit(ReviewAdded(review)),
    );
  }

  Future<void> _onAddReply(AddReply event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    final result = await addReply(
      params: AddReplyParams(
        type: event.type,
        id: event.id,
        reviewId: event.reviewId,
        comment: event.comment,
      ),
    );
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (reply) => emit(ReplyAdded(reply)),
    );
  }

  Future<void> _onLoadReplies(
    LoadReplies event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await getReplies(params: GetRepliesParams(event.reviewId));
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (replies) => emit(RepliesLoaded(replies)),
    );
  }

  Future<void> _onEditReply(EditReply event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    final result = await editReply(
      params: EditReplyParams(replyId: event.replyId, comment: event.comment),
    );
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (reply) => emit(ReplyEdited(reply)),
    );
  }

  Future<void> _onDeleteReply(
    DeleteReply event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await deleteReply(params: DeleteReplyParams(event.replyId));
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (success) => emit(ReplyDeleted(event.replyId)),
    );
  }

  Future<void> _onDeleteReviewPart(
    DeleteReviewPart event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await deleteReviewPart(
      params: DeleteReviewPartParams(
        type: event.type,
        id: event.id,
        target: event.target,
      ),
    );
    result.fold(
      (failure) => emit(ReviewError(_getErrorMessage(failure.message))),
      (review) => emit(ReviewPartDeleted(review)),
    );
  }

  String _getErrorMessage(String? message) {
    if (message == null || message.isEmpty) {
      return 'حدث خطأ غير متوقع';
    }

    // تحسين رسائل الخطأ
    if (message.contains('ServerException')) {
      return 'خطأ في الاتصال بالخادم. يرجى المحاولة مرة أخرى.';
    }

    if (message.contains('NetworkException')) {
      return 'خطأ في الاتصال بالإنترنت. يرجى التحقق من الاتصال.';
    }

    if (message.contains('Unauthorized')) {
      return 'غير مصرح لك بهذا الإجراء. يرجى تسجيل الدخول مرة أخرى.';
    }

    return message;
  }
}
