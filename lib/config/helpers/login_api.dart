import 'package:dio/dio.dart';
import 'package:poke_app/domain/entities/response/login_response_entity.dart';
import 'package:poke_app/infrastructure/model/request/login_request_model.dart';
import 'package:poke_app/infrastructure/model/response/login_response_model.dart';

class LoginApi {
  final _dio = Dio();

  Future fetchUser(LoginRequestModel loginRequest) async {
    try {
      final response = await _dio.post(
        'https://dummyjson.com/auth/login',
        data: loginRequest.toJson(),
        options: Options(
          validateStatus: (status) =>
              status != null && status < 500, // Acepta 400 como válida
        ),
      );
      if (response.statusCode == 200 && response.data != null) {
        final loginModel = LoginResponseModel.fromJsonMap(response.data);
        return LoginResponseEntity(
          data: loginModel.loginPokeEntity(),
          success: true,
        );
      } else {
        return LoginResponseEntity(
          errorMessage: 'Credenciales invalidas',
          success: false,
        );
      }
    } catch (e) {
      print('Error fetching user: $e');
    }
  }
}
