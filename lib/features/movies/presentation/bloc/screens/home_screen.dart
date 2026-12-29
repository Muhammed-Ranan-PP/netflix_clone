import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_event.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_state.dart';
import 'package:netflix_clone/features/movies/domain/entities/movie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget movieCard(Movie movie) {
    return Container(
      width: 120,
      margin: const EdgeInsets.all(8),
      child: Column(
        children: [
          Image.network(
            'https://image.tmdb.org/t/p/w200${movie.posterPath}',
            height: 160,
            fit: BoxFit.cover,
          ),
          Text(
            movie.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    context.read<MovieBloc>().add(FetchPopularMovies());
    context.read<MovieBloc>().add(FetchTrendingMovies());
    context.read<MovieBloc>().add(FetchTopRatedMovies());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'NETFLIX',
          style: TextStyle(
            color: Colors.red,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon:  Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon:  Icon(Icons.person, color: Colors.white),
          ),
        ],
      ),
      body: BlocBuilder<MovieBloc, MovieState>(
        builder: (context, state) {
          if (state is MovieLoading) {
            return  Center(child: CircularProgressIndicator());
          }

          if (state is MovieLoaded) {
            return ListView(
              children: [
                // Featured Movie Banner
                if (state.popularMovies.isNotEmpty)
                  Stack(
                    children: [
                      Image.network(
                        'https://image.tmdb.org/t/p/w1280${state.popularMovies[0].backdropPath}',
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                      ),

                      Positioned(
                        bottom: 65,
                        left: 15,
                        child: Text(
                          state.popularMovies[0].title,
                          style:  TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Positioned(
  bottom: 15,
  left: 15,
  child: Row(
    children: [
      ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.play_arrow),
        label: const Text('Play'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),

       SizedBox(width: 10),

      ElevatedButton.icon(
        onPressed: () {},
        icon:  Icon(Icons.add),
        label:  Text('My List'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey,
          foregroundColor: Colors.white,
        ),
      ),
    ],
  ),
),
                    ],
                  ),

                // Popular Movies
                 Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Popular Movies',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.popularMovies.length,
                    itemBuilder: (context, index) {
                      final movie = state.popularMovies[index];
                      return movieCard(movie);
                    },
                  ),
                ),

                // Trending Movies
                 Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Trending Movies',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.trendingMovies.length,
                    itemBuilder: (context, index) {
                      final movie = state.trendingMovies[index];
                      return movieCard(movie);
                    },
                  ),
                ),

                // Top Rated Movies
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Top Rated Movies',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.topRatedMovies.length,
                    itemBuilder: (context, index) {
                      final movie = state.topRatedMovies[index];
                      return movieCard(movie);
                    },
                  ),
                ),
              ],
            );
          }

          if (state is MovieError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
