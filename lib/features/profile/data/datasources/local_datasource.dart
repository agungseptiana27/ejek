import 'package:hive/hive.dart';

import '../models/profile_model.dart';

abstract class ProfileLocalDatasource {
  Future<List<ProfileModel>> getAllUsers();
  Future<ProfileModel> getUser(int id);
}

class ProfileLocalDatasourceImpl extends ProfileLocalDatasource {
  final Box box;

  ProfileLocalDatasourceImpl({required this.box});
  
  @override
  Future<List<ProfileModel>> getAllUsers() async {
    return box.get("getAllUsers");
    
  }

  @override
  Future<ProfileModel> getUser(int id) async {
    return box.get("getUser");
  }
}
