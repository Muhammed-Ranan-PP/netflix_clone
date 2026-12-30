import 'package:netflix_clone/features/movies/domain/entities/movie.dart';

abstract class MovieState {}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class MovieLoaded extends MovieState {
  final List<Movie> popularMovies;
  final List<Movie> trendingMovies;
  final List<Movie> topRatedMovies;
  final List<Movie> watchlist;
  MovieLoaded({
    this.popularMovies = const [],
    this.trendingMovies = const [],
    this.topRatedMovies = const [],
    this.watchlist = const [],
  });
}

class MovieError extends MovieState {
  final String message;
  MovieError(this.message);
}

class MovieSearchLoading extends MovieState {}

class MovieSearchLoaded extends MovieState {
  final List<Movie> searchResults;
  MovieSearchLoaded(this.searchResults);
}

class MovieSearchError extends MovieState {
  final String message;
  MovieSearchError(this.message);
}
