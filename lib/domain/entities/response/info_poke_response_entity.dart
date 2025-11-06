import 'package:poke_app/domain/entities/info_poke_entity.dart';

class InfoPokeResponseEntity {
  final List<InfoPokeEntity>? data;
  final String? errorMessage;
  final bool success;

  InfoPokeResponseEntity({this.data, this.errorMessage, required this.success});
}
