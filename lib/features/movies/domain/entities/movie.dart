class Movie {
  int id;
  String title;
    String overview;
  String posterPath;
  String backdropPath;
  double voteAverage;
  String releaseDate;
   Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
  });
}