import 'package:dio/dio.dart';

class MovieService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      headers: {
        'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0Njg0ZThkY2IyMDc2YjcyNTQxYjhjOWEwYzRkZmZkYSIsIm5iZiI6MTc5ODA4OTI1Ni4xMTIsInN1YiI6IjZiMmNhYTI4ODM4NmM1NzNhMzgxZjk0MSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Vd0yYLqV-NM0uI1ypb13GRRjP-ytzJmdyevJyNsLA50',
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<void> fetchPopularMovies() async {
    final response = await dio.get('/movie/popular');

    print(response.data);
  }
}