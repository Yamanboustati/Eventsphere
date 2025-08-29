import '../../domain/usecases/check_in.dart';

abstract class QrEvent {}

class QrScannedEvent extends QrEvent {
  final CheckInParams params;
  QrScannedEvent(this.params);
}
