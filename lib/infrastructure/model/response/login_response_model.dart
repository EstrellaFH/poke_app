import 'package:poke_app/domain/entities/login_poke_entity.dart';

class LoginResponseModel {
  final String accessToken;
  final int id;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;

  LoginResponseModel({
    required this.accessToken,
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
  });

  factory LoginResponseModel.fromJsonMap(Map<String, dynamic> json) =>
      LoginResponseModel(
        accessToken: json["accessToken"],
        id: json['id'],
        firstName: json['firstName'],
        lastName: json['lastName'],
        gender: json['gender'],
        image: json['image'],
      );

  Map<String, dynamic> toJson() => {
    "accessToken": accessToken,
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
    "gender": gender,
    "image": image,
  };

  LoginPokeEntity loginPokeEntity() => LoginPokeEntity(
    firstName: firstName,
    gender: gender,
    image: image,
    lastName: lastName,
  );
}
