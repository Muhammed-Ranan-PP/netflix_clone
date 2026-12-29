
import 'dart:convert';

import 'package:netflix_clone/features/movies/data/models/movie_model.dart';
import 'package:netflix_clone/core/network/dio_client.dart';

class MovieRemoteDatasource {
  final DioClient dioClient ;
  MovieRemoteDatasource(this.dioClient);
  Future<List<MovieModel>>getPopularMovies()async{
    final response = await dioClient.dio.get("/movie/popular");
  return (response.data['results'] as List)
    .map<MovieModel>((json) {
  return MovieModel.fromJson(json);
}).toList();
  }

  Future<List<MovieModel>> getTrendingMovies() async {
  final response = await dioClient.dio.get('/trending/movie/day');

  return (response.data['results'] as List)
      .map<MovieModel>((json) {
    return MovieModel.fromJson(json);
  }).toList();
}
Future<List<MovieModel>>getTopRatedMovies()async{
  final response = await dioClient.dio.get("/movie/top_rated");
  return (response.data['results']as List)
  .map<MovieModel>((json){
    return MovieModel.fromJson(json);
  }).toList();
}
}