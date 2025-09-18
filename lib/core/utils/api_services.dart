import 'package:dio/dio.dart' show Dio;

class ApiServices {
  final _baseurl='https://www.googleapis.com/books/v1/';
  final Dio dio;
  ApiServices(this.dio);
  Future<Map<String,dynamic>> get({required String  endpoint}) async {
  final response = await dio.get('$_baseurl$endpoint');
  return response.data;
}
}