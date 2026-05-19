import 'package:my_ca/features/profile/data/datasources/remote_datasource.dart';

void main() async {
  final ProfileRemoteDatasourceImpl profileRemoteDatasourceImpl =
      ProfileRemoteDatasourceImpl();

  var respose = await profileRemoteDatasourceImpl.getUser(1);

  // for (var element in respose) {
  //   print(element.toJson());
  // }
  print(respose.toJson());
}
