import 'package:equatable/equatable.dart';

abstract class MyEventsEvent extends Equatable {
  const MyEventsEvent();
  @override
  List<Object?> get props => [];
}

class GetMyEventsEvent extends MyEventsEvent {}
