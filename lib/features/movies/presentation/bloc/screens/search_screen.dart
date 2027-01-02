import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_event.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_state.dart';
import 'package:netflix_clone/core/routes/app_routes.dart';
import 'package:netflix_clone/features/movies/domain/entities/movie.dart';

class SearchScreen extends StatefulWidget {
 const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  Timer? debounce;

  void searchMovies(String query) {
    if (debounce?.isActive ?? false) {
      debounce!.cancel();
    }

    if (query.trim().isEmpty) {
      context.read<MovieBloc>().add(ClearSearch());
      return;
    }

    debounce = Timer(Duration(milliseconds: 500), () {
      context.read<MovieBloc>().add(SearchMovies(query.trim()));
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    debounce?.cancel();
    super.dispose();
  }

  Widget movieCard(Movie movie, BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.movieDetails, arguments: movie);
      },
      child: Column(
        children: [
          Image.network(
            'https://image.tmdb.org/t/p/w200${movie.posterPath}',
            height: 160,
            width: 110,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 160,
                width: 110,
                color: Colors.grey.shade900,
                child: Icon(Icons.movie, color: Colors.grey),
              );
            },
          ),

          SizedBox(height: 5),

          SizedBox(
            width: 110,
            child: Text(
              movie.title,
              style: TextStyle(color: Colors.white, fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
   appBar: AppBar(
  automaticallyImplyLeading: false,
  backgroundColor: Colors.black,
  title: Text('Search Movies', style: TextStyle(color: Colors.white)),
),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              style: TextStyle(color: Colors.white),
              onChanged: (value) {
                searchMovies(value);
              },
              decoration: InputDecoration(
                hintText: 'Search movies...',
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Colors.white),
                suffixIcon: IconButton(
                  onPressed: () {
                    searchController.clear();

                    if (debounce?.isActive ?? false) {
                      debounce!.cancel();
                    }

                    context.read<MovieBloc>().add(ClearSearch());
                  },
                  icon: Icon(Icons.close, color: Colors.white),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          Expanded(
            child: BlocBuilder<MovieBloc, MovieState>(
              builder: (context, state) {
                if (state is MovieSearchLoading) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state is MovieSearchLoaded) {
                  if (state.searchResults.isEmpty) {
                    return Center(
                      child: Text(
                        'No movies found',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.55,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 15,
                    ),
                    itemCount: state.searchResults.length,
                    itemBuilder: (context, index) {
                      final movie = state.searchResults[index];

                      return movieCard(movie, context);
                    },
                  );
                }

                if (state is MovieSearchError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                return Center(
                  child: Text(
                    'Search for your favourite movies',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
  backgroundColor: Colors.black,
  selectedItemColor: Colors.red,
  unselectedItemColor: Colors.grey,
  currentIndex: 1,
  onTap: (index) {
    if (index == 0) {
      Navigator.pop(context);
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, AppRoutes.watchlist);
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