import 'package:flutter/material.dart';
import 'package:poke_app/config/helpers/login_api.dart';
import 'package:poke_app/domain/entities/response/login_response_entity.dart';
import 'package:poke_app/infrastructure/model/request/login_request_model.dart';

class LoginPokeProvider extends ChangeNotifier {
  final loginApi = LoginApi();

  Future<LoginResponseEntity> loginPoke(String email, String password) async {
    final loginRequest = LoginRequestModel(username: email, password: password);
    //llamada al servicio
    return await loginApi.fetchUser(loginRequest);
  }
}
