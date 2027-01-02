import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_event.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_state.dart';
import 'package:netflix_clone/core/routes/app_routes.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
  automaticallyImplyLeading: false,
  backgroundColor: Colors.black,
  title: Text(' My List ', style: TextStyle(color: Colors.white)),
),
      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state is MovieLoaded) {
            if (state.watchlist.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.movie_outlined,
                      color: Colors.grey,
                      size: 65,
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Your List is Empty",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Movies you add will appear here",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: state.watchlist.length,
              itemBuilder: (context, index) {
                final movie = state.watchlist[index];

                return Card(
                  color: Colors.grey.shade900,
                  margin: EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(8),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.movieDetails,
                        arguments: movie,
                      );
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        'https://image.tmdb.org/t/p/w200${movie.posterPath}',
                        width: 60,
                        height: 85,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 60,
                            height: 85,
                            color: Colors.black,
                            child: Icon(
                              Icons.movie,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                    title: Text(
                      movie.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        '⭐ ${movie.voteAverage}',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        context.read<MovieBloc>().add(
                          RemoveFromWatchList(movie.id),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Removed from My List'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                );
              },
            );
          }

          if (state is MovieError) {
            return Center(
              child: Text(
                'Something went wrong',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
  backgroundColor: Colors.black,
  selectedItemColor: Colors.red,
  unselectedItemColor: Colors.grey,
  currentIndex: 2,
  onTap: (index) {
    if (index == 0) {
      Navigator.pop(context);
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, AppRoutes.search);
    }
  },
  items: [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.search),
      label: 'Search',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.bookmark),
      label: 'My List',
    ),
  ],
),
    );
  }
}