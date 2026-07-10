import 'package:app/features/auth/auth_web_service.dart';
import 'package:app/features/pages/home/models/response_model.dart';
import 'package:dio/dio.dart';

class AuthRepo {
  final AuthWebService authWebService;
  AuthRepo(this.authWebService);
  Future<ResponseModel> logInRepo({required String email, required String password}) async {
    Response response = await authWebService.logIn( email,  password);
      ResponseModel responseModel = ResponseModel.fromJson(response.data);
      return responseModel;

  }
}
