import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

import 'features/profile/data/datasources/local_datasource.dart';
import 'features/profile/data/datasources/remote_datasource.dart';
import 'features/profile/data/models/profile_model.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_all_users.dart';
import 'features/profile/domain/usecases/get_user.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';

var myinjection =
    GetIt.instance; // ini merupakan tempat penampungansemua dependensi

// Kita akan meng-injek semua dependensi
Future<void> init() async {
  ///General Dependencies
  // Hive
  Hive.registerAdapter(ProfileModelAdapter());
  var box = await Hive.openBox("profile_box");
  myinjection.registerLazySingleton(() => box);

  //Http
  myinjection.registerLazySingleton(() => http.Client());

  /// Feature - Profile
  // BLoC
  myinjection.registerFactory(
    () => ProfileBloc(getAllUsers: myinjection(), getUser: myinjection()),
  );

  // Usecase
  myinjection.registerLazySingleton(() => GetAllUsers(myinjection()));
  myinjection.registerLazySingleton(() => GetUser(myinjection()));

  // REPOSITORY
  myinjection.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      profileLocalDatasource: myinjection(),
      profileRemoteDatasource: myinjection(),
      box: myinjection(),
    ),
  );

  // DATA SOURCE
  myinjection.registerLazySingleton<ProfileLocalDatasource>(
    () => ProfileLocalDatasourceImpl(box: myinjection()),
  );
  myinjection.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(client: myinjection()),
  );
}
