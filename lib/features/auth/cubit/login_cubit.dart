// import 'dart:developer';
// import 'package:app/config/cache_constans.dart';
// import 'package:app/config/cache_helper.dart';
import 'package:app/error/faliure.dart';
// import 'package:app/features/models/response_model.dart';
import 'package:bloc/bloc.dart';
// import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final _baseUrl = 'https://marketi-app.onrender.com';
  final _path = '/api/v1/auth/';
  final _endPoint = 'signIn';
  LoginCubit() : super(LoginInitial());
  Future<void> logIn({required String email, required String password}) async {
    try {
      emit(LogInLoading());

      /* Response response = await Dio().post('$_baseUrl$_path$_endPoint', data: {
        "email": email,
        "password": password,
      }); */
      /* ResponseModel responseModel = ResponseModel.fromJson(response.data); */
      /* CacheHelper.set(key: CacheConstants.token, value: responseModel.token); */
      /* log(responseModel.token.toString());
      print("object ${responseModel.message}"); */
      emit(LogInSuccess());
    } on Exception catch (e) {
      emit(LogInError(ApiErrorHandler.handle(e)));
    }
  }
}

