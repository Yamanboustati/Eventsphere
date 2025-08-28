import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../../domain/usecases/create_booking.dart';
import '../../domain/usecases/get_booking_details.dart';
import '../models/booking_model.dart';

abstract class MyTicketsRemoteDataSource {
  Future<List<BookingModel>> getMyBookings(String token);

  Future<BookingModel> createBooking(CreateBookingParams params, String token);

  Future<BookingModel> getBookingDetails(
    GetBookingDetailsParams params,
    String token,
  );
}

class MyTicketsRemoteDataSourceImpl implements MyTicketsRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  MyTicketsRemoteDataSourceImpl({required this.client, required this.baseUrl});

  Future<Map<String, String>> _getHeaders(String token) async {
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  @override
  Future<List<BookingModel>> getMyBookings(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/bookings/user'),
      headers: await _getHeaders(token),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['bookings'] as List)
          .map((e) => BookingModel.fromJson(e))
          .toList();
    } else {
      throw ServerException(message: 'Failed to load your tickets');
    }
  }

  @override
  Future<BookingModel> createBooking(
    CreateBookingParams params,
    String token,
  ) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/bookings'),
      headers: await _getHeaders(token),
      body: json.encode(params.toJson()),
    );

    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return BookingModel.fromJson(data['booking']);
    } else {
      final errorData = json.decode(response.body);
      throw ServerException(
        message: errorData['details'] ?? 'Failed to create booking',
      );
    }
  }

  @override
  Future<BookingModel> getBookingDetails(
    GetBookingDetailsParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/booking/${params.bookingId}'),
      headers: await _getHeaders(token),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return BookingModel.fromJson(data['booking']);
    } else {
      throw ServerException(message: 'Failed to load ticket details');
    }
  }
}
