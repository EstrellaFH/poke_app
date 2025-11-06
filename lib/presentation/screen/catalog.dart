import 'package:flutter/material.dart';
import 'package:poke_app/domain/entities/response/info_poke_response_entity.dart';
import 'package:poke_app/presentation/provider/info_poke_provider.dart';
import 'package:provider/provider.dart';

class Catalog extends StatefulWidget {
  @override
  _CatalogState createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  late Future<InfoPokeResponseEntity> _futurePokemons;

  @override
  void initState() {
    super.initState();
    final infoPokeProvider = Provider.of<InfoPokeProvider>(
      context,
      listen: false,
    );
    _futurePokemons = infoPokeProvider.loadPokemons();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pokemones'),
        backgroundColor: Color(0xFFBEBCBC),
      ),
      body: FutureBuilder(
        future: _futurePokemons,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error al cargar Pokemones'));
          }
          //Se trae el data
          final response = snapshot.data;

          if (response == null ||
              !response.success ||
              response.data == null ||
              response.data!.isEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    response?.errorMessage ??
                        'No se encontro información de Pokemones',
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            });
            return Center(child: Text('No hay Pokemones Disponibles'));
          }

          final pokemons = response.data!;

          return ListView.separated(
            itemCount: pokemons.length,
            itemBuilder: (context, index) {
              final pokemon = pokemons[index];
              return ListTile(
                title: Text(pokemon.name),
                trailing: Icon(Icons.arrow_forward_ios_rounded),
              );
            },
            separatorBuilder: (context, index) => const Divider(),
          );
        },
      ),
    );
  }
}
