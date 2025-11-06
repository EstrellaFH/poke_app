import 'package:poke_app/domain/entities/login_poke_entity.dart';

class LoginResponseEntity {
  final LoginPokeEntity? data;
  final String? errorMessage;
  final bool success;

  LoginResponseEntity({this.data, this.errorMessage, required this.success});
}
