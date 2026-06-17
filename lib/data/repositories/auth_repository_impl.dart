import 'package:firebase_notes_manager/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_notes_manager/domain/entities/user.dart';
import 'package:firebase_notes_manager/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Stream<AppUser?> get authStateChanges => _remoteDataSource.authStateChanges;

  @override
  AppUser? get currentUser => _remoteDataSource.currentUser;

  @override
  Future<void> signup({required String name, required String email, required String password}) async {
    await _remoteDataSource.signup(name: name, email: email, password: password);
  }

  @override
  Future<void> login({required String email, required String password}) async {
    await _remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<void> logout() async {
    await _remoteDataSource.logout();
  }
}
