import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/core/injection.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/screens/home_screen.dart';

void main() {
  final movieBloc = initDependencies();

  runApp(MyApp(movieBloc: movieBloc));
}

class MyApp extends StatelessWidget {
  final MovieBloc movieBloc;

  const MyApp({super.key, required this.movieBloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => movieBloc,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
  }
}