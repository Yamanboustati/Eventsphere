abstract class QrState {}

class QrInitial extends QrState {}

class QrLoading extends QrState {}

class QrSuccess extends QrState {
  final String message;
  QrSuccess(this.message);
}

class QrFailure extends QrState {
  final String error;
  QrFailure(this.error);
}
