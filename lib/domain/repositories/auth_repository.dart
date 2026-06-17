import 'package:firebase_notes_manager/domain/entities/user.dart';

abstract class AuthRepository {
  Stream<AppUser?> get authStateChanges;
  AppUser? get currentUser;
  Future<void> signup({required String name, required String email, required String password});
  Future<void> login({required String email, required String password});
  Future<void> logout();
}
