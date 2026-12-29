abstract class MovieEvent  {}

class FetchPopularMovies extends MovieEvent{}
class FetchTrendingMovies extends MovieEvent {}
class FetchTopRatedMovies extends MovieEvent {}