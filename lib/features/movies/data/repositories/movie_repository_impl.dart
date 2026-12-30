import 'package:netflix_clone/features/movies/data/datasources/movie_remote_datasource.dart';
import 'package:netflix_clone/features/movies/domain/entities/movie.dart';
import 'package:netflix_clone/features/movies/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository{
  final MovieRemoteDatasource remoteDatasource;
  MovieRepositoryImpl(this.remoteDatasource);
  @override
  Future<List<Movie>>getPopularMovies()async{
     final models = await remoteDatasource.getPopularMovies();
     return models.map((model){
      return model.toEntity();
     }).toList();
  }
  @override
Future<List<Movie>> getTrendingMovies() async {
  final models = await remoteDatasource.getTrendingMovies();

  return models.map((movie) => movie.toEntity()).toList();
}
@override
Future<List<Movie>> getTopRatedMovies() async {
  final models = await remoteDatasource.getTopRatedMovies();

  return models.map((movie) => movie.toEntity()).toList();
}
@override
Future<List<Movie>>searchMovies(String query)async{
  final models = await remoteDatasource.searchMovies(query);
   return models.map((movie){
    return movie.toEntity();
   }).toList();
}
  
}