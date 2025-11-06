import 'package:flutter/material.dart';
import 'package:poke_app/config/helpers/get_poke_api.dart';
import 'package:poke_app/domain/entities/info_poke_entity.dart';
import 'package:poke_app/domain/entities/response/info_poke_response_entity.dart';

class InfoPokeProvider extends ChangeNotifier {
  final getPoke = GetPokeApi();
  final List<InfoPokeEntity> _pokemonNames = [];

  List<InfoPokeEntity> get pokemonNames => _pokemonNames;

  Future<InfoPokeResponseEntity> loadPokemons() async {
    // llamada al sesvicio Pokemon
    final response = await getPoke.getpokemon();

    if (response.success && response.data != null) {
      _pokemonNames.clear();
      _pokemonNames.addAll(response.data!);
      notifyListeners();
    }
    return response;
  }
}
