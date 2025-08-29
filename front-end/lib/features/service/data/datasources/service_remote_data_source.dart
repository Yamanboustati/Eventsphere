import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/usecases/accept_order.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/add_service.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/delete_service.dart';
import '../../domain/usecases/get_accepted_reservation.dart';
import '../../domain/usecases/get_one_product.dart';
import '../../domain/usecases/get_one_service.dart';
import '../../domain/usecases/get_pending_reservation.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_rejected_reservation.dart';
import '../../domain/usecases/reject_order.dart';
import '../../domain/usecases/update_product.dart';
import '../../domain/usecases/update_service.dart';
import '../models/orders_model.dart';
import '../models/product_model.dart';
import '../models/service_category_model.dart';
import '../models/service_model.dart';

abstract class ServiceRemoteDataSource {
  Future<List<ServiceCategoryModel>> getCategories(String token);
  Future<String> addService(AddServiceParams params, String token);
  Future<String> addProduct(AddProductParams params, String token);
  Future<List<ServiceModel>> getServices(String token);
  Future<ServiceModel> getOneService(GetOneServiceParams params, String token);
  Future<List<OrdersModel>> getPendingReservation(
    GetPendingReservationParams params,
    String token,
  );
  Future<String> acceptOrder(AcceptOrderParams params, String token);
  Future<String> rejectOrder(RejectOrderParams params, String token);
  Future<List<OrdersModel>> getAcceptedReservation(
    GetAcceptedReservationParams params,
    String token,
  );
  Future<List<OrdersModel>> getRejectedReservation(
    GetRejectedReservationParams params,
    String token,
  );
  Future<String> updateService(UpdateServiceParams params, String token);
  Future<String> deleteService(DeleteServiceParams params, String token);
  Future<List<ProductModel>> getProducts(GetProductParams params, String token);
  Future<String> updateProduct(UpdateProductParams params, String token);
  Future<String> deleteProduct(DeleteProductParams params, String token);
  Future<ProductModel> getOneProduct(GetOneProductParams params, String token);
}

class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  ServiceRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<List<ServiceCategoryModel>> getCategories(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/categories/services'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> jsonList = decoded['categories'];
      return jsonList
          .map((jsonItem) => ServiceCategoryModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> addService(AddServiceParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/services');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['category_id'] = params.categoryId.toString();
    request.fields['name'] = params.name;
    if (params.description != null) {
      request.fields['description'] = params.description!;
    }
    if (params.longitude != null) {
      request.fields['longitude'] = params.longitude.toString();
    }
    if (params.latitude != null) {
      request.fields['latitude'] = params.latitude.toString();
    }
    if (params.photo != null &&
        params.photo!.isNotEmpty &&
        !params.photo!.startsWith('http')) {
      final file = File(params.photo!);
      if (await file.exists()) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'photo',
            file.path,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      final body = jsonDecode(response.body);
      return body['service']['id'].toString();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> addProduct(AddProductParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/services/${params.serviceId}/products');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['name'] = params.name;
    request.fields['price'] = params.price.toString();
    if (params.description != null) {
      request.fields['description'] = params.description!;
    }
    if (params.quantity != null) {
      request.fields['quantity'] = params.quantity!.toString();
    }
    if (params.photo != null &&
        params.photo!.isNotEmpty &&
        !params.photo!.startsWith('http')) {
      final file = File(params.photo!);
      if (await file.exists()) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'photo',
            file.path,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      final body = jsonDecode(response.body);
      return body['id'].toString();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<ServiceModel>> getServices(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/myservices'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> jsonList = decoded["services"];
      return jsonList
          .map((jsonItem) => ServiceModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<ServiceModel> getOneService(
    GetOneServiceParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/services/${params.serviceId}'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final serviceJson = body['service'] as Map<String, dynamic>;
      return ServiceModel.fromJson(serviceJson);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<OrdersModel>> getPendingReservation(
    GetPendingReservationParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse(
        '$baseUrl/api/orders/provider?status=pending&service_id=${params.serviceId}',
      ),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final ordersList = decoded['orders'] as List<dynamic>;
      return ordersList
          .map(
            (orderJson) =>
                OrdersModel.fromJson(orderJson as Map<String, dynamic>),
          )
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> acceptOrder(AcceptOrderParams params, String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/orders/${params.orderId}/accept'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> rejectOrder(RejectOrderParams params, String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/orders/${params.orderId}/reject'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<OrdersModel>> getAcceptedReservation(
    GetAcceptedReservationParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse(
        '$baseUrl/api/orders/provider?status=accepted&service_id=${params.serviceId}',
      ),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final ordersList = decoded['orders'] as List<dynamic>;
      return ordersList
          .map(
            (orderJson) =>
                OrdersModel.fromJson(orderJson as Map<String, dynamic>),
          )
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<OrdersModel>> getRejectedReservation(
    GetRejectedReservationParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse(
        '$baseUrl/api/orders/provider?status=rejected&service_id=${params.serviceId}',
      ),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final ordersList = decoded['orders'] as List<dynamic>;
      return ordersList
          .map(
            (orderJson) =>
                OrdersModel.fromJson(orderJson as Map<String, dynamic>),
          )
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> updateService(UpdateServiceParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/services/${params.serviceId}');

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    if (params.name != null) {
      request.fields['name'] = params.name!;
    }
    if (params.description != null) {
      request.fields['description'] = params.description!;
    }
    if (params.longitude != null) {
      request.fields['longitude'] = params.longitude.toString();
    }
    if (params.latitude != null) {
      request.fields['latitude'] = params.latitude.toString();
    }
    if (params.photo != null &&
        params.photo!.isNotEmpty &&
        !params.photo!.startsWith('http')) {
      final file = File(params.photo!);
      if (await file.exists()) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'photo',
            file.path,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> deleteService(DeleteServiceParams params, String token) async {
    final uri = Uri.parse('$baseUrl/api/services/${params.serviceId}');

    final request = http.MultipartRequest('DELETE', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<List<ProductModel>> getProducts(
    GetProductParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/services/${params.serviceId}/products'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> jsonList = decoded['products'] as List<dynamic>;
      return jsonList
          .map((jsonItem) => ProductModel.fromJson(jsonItem))
          .toList();
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> updateProduct(UpdateProductParams params, String token) async {
    final uri = Uri.parse(
      '$baseUrl/api/services/${params.serviceId}/products/${params.productId}',
    );

    final request = http.MultipartRequest('POST', uri);

    request.headers['Authorization'] = 'Bearer $token';

    if (params.name != null) {
      request.fields['name'] = params.name!;
    }
    if (params.description != null) {
      request.fields['description'] = params.description!;
    }
    if (params.price != null) {
      request.fields['price'] = params.price.toString();
    }
    if (params.quantity != null) {
      request.fields['quantity'] = params.quantity!;
    }
    if (params.photo != null &&
        params.photo!.isNotEmpty &&
        !params.photo!.startsWith('http')) {
      final file = File(params.photo!);
      if (await file.exists()) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'photo',
            file.path,
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<String> deleteProduct(DeleteProductParams params, String token) async {
    final uri = Uri.parse(
      '$baseUrl/api/services/${params.serviceId}/products/${params.productId}',
    );

    final request = http.MultipartRequest('DELETE', uri);

    request.headers['Authorization'] = 'Bearer $token';

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return body['message'];
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }

  @override
  Future<ProductModel> getOneProduct(
    GetOneProductParams params,
    String token,
  ) async {
    final response = await client.get(
      Uri.parse(
        '$baseUrl/api/services/${params.serviceId}/products/${params.productId}',
      ),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final productJson = body['product'] as Map<String, dynamic>;
      return ProductModel.fromJson(productJson);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown error',
      );
    }
  }
}
