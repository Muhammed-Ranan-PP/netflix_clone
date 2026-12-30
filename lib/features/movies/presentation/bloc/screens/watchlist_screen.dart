import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_event.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_state.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("My List", style: TextStyle(color: Colors.white)),
      ),
      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state is MovieLoaded) {
            if (state.watchlist.isEmpty) {
              return Center(
                child: Text(
                  "Your List is Empty",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            return ListView.builder(
              itemCount: state.watchlist.length,
              itemBuilder: (context, index) {
                final movie = state.watchlist[index];
                return ListTile(
                  leading: Image.network(
                    'https://image.tmdb.org/t/p/w200${movie.posterPath}',
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(
                    movie.title,
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    '⭐ ${movie.voteAverage}',
                    style: TextStyle(color: Colors.grey),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      context.read<MovieBloc>().add(
                        RemoveFromWatchList(movie.id),
                      );
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                );
              },
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
