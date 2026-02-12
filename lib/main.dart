import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'package:desafio_cubos/screens/movie_screen.dart';



Future<void> main() async {

  await dotenv.load(fileName: ".env");

  runApp(const GetMaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Desafio Cubos - Junior',
    home: MovieScreen(),
  ));
}