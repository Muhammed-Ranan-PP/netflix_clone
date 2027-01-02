import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_clone/core/injection.dart';
import 'package:netflix_clone/core/routes/app_routes.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await Hive.initFlutter();
  await Hive.openBox('watchlist');

  final movieBloc = initDependencies();

  runApp(MyApp(movieBloc: movieBloc));
}

class MyApp extends StatelessWidget {
  final MovieBloc movieBloc;

  const MyApp({super.key, required this.movieBloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => movieBloc,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
