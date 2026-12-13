import 'package:dio/dio.dart';
import 'package:elearning_mobile/core/network/api_client.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeApiClient extends Fake implements ApiClient {
  Object? responseBody;
  int statusCode = 200;
  Exception? exceptionToThrow;

  String? lastPath;
  Map<String, dynamic>? lastQueryParameters;

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    lastPath = path;
    lastQueryParameters = queryParameters;

    final exception = exceptionToThrow;
    if (exception != null) {
      throw exception;
    }

    return Response<T>(
      requestOptions: RequestOptions(path: path),
      data: responseBody as T?,
      statusCode: statusCode,
    );
  }
}
