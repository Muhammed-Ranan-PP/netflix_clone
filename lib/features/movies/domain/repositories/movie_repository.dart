import 'package:netflix_clone/features/movies/domain/entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>>getPopularMovies();
  Future<List<Movie>> getTrendingMovies();
  Future<List<Movie>>getTopRatedMovies();
  Future<List<Movie>>searchMovies(String query);
}