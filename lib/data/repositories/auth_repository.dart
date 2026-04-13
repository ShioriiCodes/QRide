import 'package:qride_app/data/datasources/auth_remote_datasource.dart';

class AuthRepository {
  AuthRepository({AuthRemoteDataSource? remote}) : _remote = remote ?? AuthRemoteDataSource();

  final AuthRemoteDataSource _remote;

  Future<void> login(String email, String password) {
    return _remote.login(email, password);
  }
}
