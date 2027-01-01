import 'package:netflix_clone/features/movies/domain/entities/movie.dart';

abstract class MovieEvent {}

class FetchPopularMovies extends MovieEvent {}

class FetchTrendingMovies extends MovieEvent {}

class FetchTopRatedMovies extends MovieEvent {}

class SearchMovies extends MovieEvent {
  final String query;
  SearchMovies(this.query);
}

class AddToWatchList extends MovieEvent {
  final Movie movie;
  AddToWatchList(this.movie);
}

class RemoveFromWatchList extends MovieEvent {
  final int movieId;
  RemoveFromWatchList(this.movieId);
}

class ClearSearch extends MovieEvent {}