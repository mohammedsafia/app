import 'package:dio/dio.dart';

class AuthWebService {
  final _baseUrl = 'https://marketi-app.onrender.com';
  final _path = '/api/v1/auth/';
  final _endPoint = 'signIn';

  
  Future<Response> logIn( String email, String password,) async {
    Response response = await Dio().post('$_baseUrl$_path$_endPoint', data: {
        "email": email,
        "password": password,
      });
    return response;
  }
}