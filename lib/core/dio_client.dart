import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

abstract class ApiServices{
  Future<Response> getRequest({
    required String urlEndpoint,
    Map<String, dynamic>? queryParameters,

  });
}

class ApiServiceImplementation extends ApiServices{
  late final Dio dio;
  ApiServiceImplementation() {
    dio = Dio();
  }
  @override
  Future<Response> getRequest({
    required String urlEndpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.get(
        urlEndpoint,
        queryParameters: queryParameters,
      );

      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('DATA: ${response.data}');

      return response;
    } on DioException catch (e) {
      debugPrint('Dio error type: ${e.type}');
      debugPrint('Dio message: ${e.message}');
      debugPrint('Dio response: ${e.response}');
      throw Exception('GET request failed');
    }
  }

}