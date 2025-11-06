class LoginRequestModel {
  final String username;
  final String password;

  LoginRequestModel({required this.username, required this.password});

  // Para convertir un JSON en LoginRequestModel
  factory LoginRequestModel.fromJsonMap(Map<String, dynamic> json) =>
      LoginRequestModel(username: json["email"], password: json["password"]);

  // Para convertir el modelo en JSON Para mandar a la API
  Map<String, dynamic> toJson() => {"username": username, "password": password};
}
