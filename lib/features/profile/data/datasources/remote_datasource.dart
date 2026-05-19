import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/profile_model.dart';

abstract class ProfileRemoteDatasource {
  Future<List<ProfileModel>> getAllUsers();
  Future<ProfileModel> getUser(int id);
}

class ProfileRemoteDatasourceImpl extends ProfileRemoteDatasource {
  final http.Client client;

  ProfileRemoteDatasourceImpl({required this.client});

  @override
  Future<List<ProfileModel>> getAllUsers() async {
    Uri url = Uri.parse("https://dummyjson.com/users");
    var response = await client.get(url);

    Map<String, dynamic> dataBody = jsonDecode(response.body);
    List<dynamic> data = dataBody["users"];
    return ProfileModel.fromJsonList(data);
  }

  @override
  Future<ProfileModel> getUser(int id) async {
    Uri url = Uri.parse("https://dummyjson.com/users/$id");
    var response = await client.get(url);

    Map<String, dynamic> data = jsonDecode(response.body);
    // Map<String, dynamic> data = dataBody["users"];
    return ProfileModel.fromJson(data);
  }
}
