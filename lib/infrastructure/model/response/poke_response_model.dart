import 'package:poke_app/domain/entities/info_poke_entity.dart';

class PokeResponseModel {
  final String name;
  final String url;

  PokeResponseModel({required this.name, required this.url});

  factory PokeResponseModel.fromJsonMap(Map<String, dynamic> json) =>
      PokeResponseModel(name: json["name"], url: json["url"]);

  Map<String, dynamic> toJson() => {"name": name, "url": url};

  InfoPokeEntity pokeEntity() => InfoPokeEntity(name: name, url: url);
}
