import 'package:netflix_clone/features/movies/domain/entities/movie.dart';

class MovieModel {
  int id;
  String title;
  String overview;
  String posterPath;
  String backdropPath;
  double voteAverage;
  String releaseDate;
  MovieModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
  });
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      releaseDate: json['release_date'] ?? '',
    );
  }
  Movie toEntity(){
    return Movie(
      id: id,
       title: title,
        overview: overview,
         posterPath: posterPath,
          backdropPath: backdropPath,
           voteAverage: voteAverage,
            releaseDate: releaseDate);
  }
}

