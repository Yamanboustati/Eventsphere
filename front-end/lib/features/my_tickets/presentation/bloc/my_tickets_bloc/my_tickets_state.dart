import 'package:equatable/equatable.dart';

import '../../../domain/entities/booking.dart';

abstract class MyTicketsState extends Equatable {
  const MyTicketsState();
  @override
  List<Object> get props => [];
}

class MyTicketsInitial extends MyTicketsState {}

class MyTicketsLoading extends MyTicketsState {}

class MyTicketsLoaded extends MyTicketsState {
  final List<Booking> bookings;
  const MyTicketsLoaded(this.bookings);
  @override
  List<Object> get props => [bookings];
}

class MyTicketsError extends MyTicketsState {
  final String message;
  const MyTicketsError(this.message);
  @override
  List<Object> get props => [message];
}