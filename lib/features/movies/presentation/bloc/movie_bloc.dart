import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/features/movies/domain/entities/movie.dart';
import 'package:netflix_clone/features/movies/domain/repositories/movie_repository.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_event.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_state.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieRepository repository;
  List<Movie> popularMovies = [];
  List<Movie> trendingMovies = [];
  List<Movie> topRatedMovies = [];
  List<Movie> watchlist = [];
  MovieBloc(this.repository) : super(MovieInitial()) {
    final box = Hive.box('watchlist');
    watchlist = box.values.map((data) {
      final movieData = Map<String, dynamic>.from(data);
      return Movie(
        id: movieData['id'],
        title: movieData['title'],
        overview: movieData['overview'],
        posterPath: movieData['posterPath'],
        backdropPath: movieData['backdropPath'],
        voteAverage: movieData['voteAverage'],
        releaseDate: movieData['releaseDate'],
      );
    }).toList();
    on<FetchPopularMovies>((event, emit) async {
      emit(MovieLoading());
      try {
        popularMovies = await repository.getPopularMovies();
        emit(
          MovieLoaded(
            popularMovies: popularMovies,
            trendingMovies: trendingMovies,
            topRatedMovies: topRatedMovies,
            watchlist: watchlist,
          ),
        );
      } catch (e) {
        emit(MovieError(e.toString()));
      }
    });
    on<FetchTrendingMovies>((event, emit) async {
      try {
        trendingMovies = await repository.getTrendingMovies();
        emit(
          MovieLoaded(
            popularMovies: popularMovies,
            trendingMovies: trendingMovies,
            topRatedMovies: topRatedMovies,
            watchlist: watchlist,
          ),
        );
      } catch (e) {
        emit(MovieError(e.toString()));
      }
    });
    on<FetchTopRatedMovies>((event, emit) async {
      try {
        topRatedMovies = await repository.getTopRatedMovies();
        emit(
          MovieLoaded(
            popularMovies: popularMovies,
            trendingMovies: trendingMovies,
            topRatedMovies: topRatedMovies,
            watchlist: watchlist,
          ),
        );
      } catch (e) {
        emit(MovieError(e.toString()));
      }
    });
    on<AddToWatchList>((event, emit) async {
      if (!watchlist.any((movie) => movie.id == event.movie.id)) {
        watchlist.add(event.movie);
        final box = Hive.box('watchlist');
        await box.put(event.movie.id, {
          'id': event.movie.id,
          'title': event.movie.title,
          'overview': event.movie.overview,
          'posterPath': event.movie.posterPath,
          'backdropPath': event.movie.backdropPath,
          'voteAverage': event.movie.voteAverage,
          'releaseDate': event.movie.releaseDate,
        });
      }
      emit(
        MovieLoaded(
          popularMovies: popularMovies,
          trendingMovies: trendingMovies,
          topRatedMovies: topRatedMovies,
          watchlist: watchlist,
        ),
      );
    });
    on<RemoveFromWatchList>((event, emit) async {
      watchlist.removeWhere((movie) => movie.id == event.movieId);
      final box = Hive.box('watchlist');
      await box.delete(event.movieId);
      emit(
        MovieLoaded(
          popularMovies: popularMovies,
          trendingMovies: trendingMovies,
          topRatedMovies: topRatedMovies,
          watchlist: watchlist,
        ),
      );
    });
    on<SearchMovies>(((event, emit) async {
      emit(MovieSearchLoading());
      try {
        final results = await repository.searchMovies(event.query);
        emit(MovieSearchLoaded(results));
      } catch (e) {
        emit(MovieSearchError(e.toString()));
      }
    }));
    on<ClearSearch>((event, emit) {
  emit(MovieInitial());
});
  }
}
