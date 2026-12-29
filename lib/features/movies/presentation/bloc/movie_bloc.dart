import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/features/movies/domain/entities/movie.dart';
import 'package:netflix_clone/features/movies/domain/repositories/movie_repository.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_event.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieRepository repository;

  List<Movie> popularMovies = [];
  List<Movie> trendingMovies = [];
  List<Movie> topRatedMovies = [];

  MovieBloc(this.repository) : super(MovieInitial()) {
    on<FetchPopularMovies>((event, emit) async {
      emit(MovieLoading());

      try {
        popularMovies = await repository.getPopularMovies();

        emit(
          MovieLoaded(
            popularMovies: popularMovies,
            trendingMovies: trendingMovies,
            topRatedMovies: topRatedMovies,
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
          ),
        );
      } catch (e) {
        emit(MovieError(e.toString()));
      }
    });
  }
}
