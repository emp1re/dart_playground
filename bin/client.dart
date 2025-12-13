import 'dart:typed_data';

import 'package:dio/dio.dart';

final dio = Dio();

class HttpResponse extends Client {
  final int? statusCode;
  final dynamic body;
  final Error? error;

  HttpResponse(this.statusCode, this.body, {this.error});
}

class Client {

  Future<HttpResponse> request({required String method, required String url, Map<String, dynamic>? body}) async {
    Response response;
    try {
      response = await dio.request(url, options: Options(method: method.toUpperCase()), data: body);
  } catch (e) {
    print('HTTP Request failed with error: $e');
    return HttpResponse(null, '', error: Error());
  }

  if (response.statusCode != null && response.statusCode != 200) {
    return HttpResponse(response.statusCode, '', error: Error());
  }

  if (response.data == null) {
    return HttpResponse(null, '', error: Error());
  }

  return HttpResponse(response.statusCode, response.data);
  }
}
