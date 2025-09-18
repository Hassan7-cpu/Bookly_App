// ignore_for_file: unreachable_switch_default, avoid_print

import 'package:dio/dio.dart';

class Failure {
  final String errormessage;
  const Failure(this.errormessage);
}

class ServerFailure extends Failure {
  const ServerFailure(super.errormessage);

  factory ServerFailure.fromDioError(DioError dioError) {
    switch (dioError.type) {
      case DioErrorType.connectTimeout:
        return const ServerFailure('Connection timeout with ApiServer');
      case DioErrorType.sendTimeout:
        return const ServerFailure('Send timeout with ApiServer');
      case DioErrorType.receiveTimeout:
        return const ServerFailure('Receive timeout with ApiServer');
      case DioErrorType.response:
        return ServerFailure.fromResponse(
          dioError.response?.statusCode ?? 0,
          dioError.response?.data,
        );
      case DioErrorType.cancel:
        return const ServerFailure('Request to ApiServer was cancelled');
      case DioErrorType.other:
      default:
        return const ServerFailure('No Internet connection or unexpected error');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(response['error']['message'] ?? 'Auth error');
    } else if (statusCode == 404) {
      return const ServerFailure('Your request not found, Please try later!');
    } else if (statusCode == 500) {
      return const ServerFailure('Internal server error, Please try later!');
    } else {
      return const ServerFailure('Oops, There was an error. Please try again!');
    }
  }
}

void main() async {
  final dio = Dio();

  try {
    final response = await dio.get('https://api.example.com/books');
    print(response.data); // عرض البيانات لو نجح
  } on DioError catch (dioError) {
    final failure = ServerFailure.fromDioError(dioError);
    print(failure.errormessage); // هيطبع رسالة الخطأ مباشرة
  }
}
