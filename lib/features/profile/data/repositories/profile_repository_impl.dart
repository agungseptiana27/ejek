import 'package:dartz/dartz.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive/hive.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/profile_model.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileRemoteDatasource profileRemoteDatasource;
  final ProfileLocalDatasource profileLocalDatasource;
  final Box box;

  ProfileRepositoryImpl({
    required this.profileRemoteDatasource,
    required this.profileLocalDatasource,
    required this.box,
  });

  @override
  Future<Either<Failure, List<Profile>>> getAllUsers() async {
    try {
      // Check Internet
      final List<ConnectivityResult> connectivityResult = await (Connectivity()
          .checkConnectivity());

      if (connectivityResult.contains(ConnectivityResult.none)) {
        // No availabel network
        // Ngambil dari lokal Datasource
        List<ProfileModel> hasil = await profileLocalDatasource.getAllUsers();
        return Right(hasil);
      } else {
        // Available network
        // Ngambil dari Remote Datasource
        List<ProfileModel> hasil = await profileRemoteDatasource.getAllUsers();
        // Put last data profile ke Box Local
        box.put("getAllUsers", hasil);

        return Right(hasil);
      }
    } catch (e) {
      return Left(Failure());
    }
  }

  @override
  Future<Either<Failure, Profile>> getUser(int id) async {
    try {
      // Check Internet
      final List<ConnectivityResult> connectivityResult = await (Connectivity()
          .checkConnectivity());

      if (connectivityResult.contains(ConnectivityResult.none)) {
        // No availabel network
        // Ngambil dari lokal Datasource
        ProfileModel hasil = await profileLocalDatasource.getUser(id);
        return Right(hasil);
      } else {
        // Available network
        // Ngambil dari Remote Datasource
        ProfileModel hasil = await profileRemoteDatasource.getUser(id);
        // Put last data profile ke box local
        box.put("getUser", hasil);

        return Right(hasil);
      }
    } catch (e) {
      return Left(Failure());
    }
  }
}
