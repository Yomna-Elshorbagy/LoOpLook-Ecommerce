
import 'package:dio/dio.dart';
//==> this package used to log requests and response
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiService {
  //==> used to handle HTTP client
  //==> used to send api requests
  final Dio dio;//=> create dio object
  //==> if dio exist use it and if not create new
  ApiService({Dio? client}) : dio = client ?? Dio() {
    dio.options.baseUrl = 'https://dummyjson.com/';
    dio.options.connectTimeout = const Duration(seconds: 15);
    dio.options.receiveTimeout = const Duration(seconds: 15);
    dio.interceptors.add(PrettyDioLogger( //==> for logs
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: true,
      compact: true,
    ));
  }

  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    return dio.get(path, queryParameters: query);
  }
}

