import 'package:dio/dio.dart';
import 'package:poke_app/domain/entities/response/info_poke_response_entity.dart';
import 'package:poke_app/infrastructure/model/response/poke_response_model.dart';

class GetPokeApi {
  final _dio = Dio();

  Future getpokemon() async {
    final response = await _dio.get(
      'https://pokeapi.co/api/v2/pokemon/',
      options: Options(
        validateStatus: (status) =>
            status != null && status < 500, // Acepta 400 como válida
      ),
    );
    if (response.statusCode == 200 && response.data != null) {
      final results = response.data['results'] as List;

      final pokeList = results.map((pokeJson) {
        final pokeModel = PokeResponseModel.fromJsonMap(pokeJson);
        return pokeModel.pokeEntity();
      }).toList();

      return InfoPokeResponseEntity(data: pokeList, success: true);
    } else {
      return InfoPokeResponseEntity(
        errorMessage: 'No se encontro información',
        success: false,
      );
    }
  }
}
