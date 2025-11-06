import 'package:flutter/material.dart';
import 'package:poke_app/presentation/provider/info_poke_provider.dart';
import 'package:poke_app/presentation/provider/login_poke_provider.dart';
import 'package:poke_app/presentation/screen/login_screen.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => InfoPokeProvider()),
        ChangeNotifierProvider(create: (_) => LoginPokeProvider()),
      ],
      child: MaterialApp(title: 'Poke Login', home: const LoginScreen()),
    );
  }
}
