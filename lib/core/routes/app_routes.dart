import 'package:flutter/material.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/screens/home_screen.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/screens/movie_details_screen.dart';
import 'package:netflix_clone/features/movies/domain/entities/movie.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/screens/watchlist_screen.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/screens/search_screen.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/screens/splash_screen.dart';

class AppRoutes {
  static String home = '/';
  static String movieDetails = '/movieDetails';
  static String watchlist = '/watchList';
  static String search = '/search';
  static String splash = '/splash';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => HomeScreen(),
    movieDetails: (context) {
      final movie = ModalRoute.of(context)!.settings.arguments as Movie;
      return MovieDetailsScreen(movie: movie);
    },
    watchlist: (context) => WatchlistScreen(),
    search: (context) => SearchScreen(),
    splash: (context)=>SplashScreen(),
  };
}
