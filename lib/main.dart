import 'package:flutter/material.dart';
import 'package:netflix_clone/service/movie_service.dart';

void main() {
  MovieService().fetchPopularMovies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
   
    );
  }
}
