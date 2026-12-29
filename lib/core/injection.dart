import 'package:netflix_clone/core/network/dio_client.dart';
import 'package:netflix_clone/features/movies/domain/repositories/movie_repository_impl.dart';
import 'package:netflix_clone/features/movies/data/datasources/movie_remote_datasource.dart';
import 'package:netflix_clone/features/movies/presentation/bloc/movie_bloc.dart';


MovieBloc initDependencies(){
final dioClient = DioClient();
final remoteDatasource = MovieRemoteDatasource(dioClient);
final repository = MovieRepositoryImpl(remoteDatasource);
final movieBloc = MovieBloc(repository);
return movieBloc;
}