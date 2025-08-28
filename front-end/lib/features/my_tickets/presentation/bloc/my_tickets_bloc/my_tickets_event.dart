import 'package:equatable/equatable.dart';

abstract class MyTicketsEvent extends Equatable {
  const MyTicketsEvent();
  @override
  List<Object?> get props => [];
}

class FetchMyTickets extends MyTicketsEvent {}

