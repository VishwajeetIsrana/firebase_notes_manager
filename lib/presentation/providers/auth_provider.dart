import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_notes_manager/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_notes_manager/data/repositories/auth_repository_impl.dart';
import 'package:firebase_notes_manager/domain/entities/user.dart';
import 'package:firebase_notes_manager/domain/repositories/auth_repository.dart';
import 'package:firebase_notes_manager/domain/usecases/login_usecase.dart';
import 'package:firebase_notes_manager/domain/usecases/logout_usecase.dart';
import 'package:firebase_notes_manager/domain/usecases/signup_usecase.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(AuthRemoteDataSource());
});

final authStateProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final signupUseCaseProvider = Provider<SignupUseCase>((ref) {
  return SignupUseCase(ref.watch(authRepositoryProvider));
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
});
