import 'package:firebase_notes_manager/domain/repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository _repository;

  SignupUseCase(this._repository);

  Future<void> call({required String name, required String email, required String password}) {
    return _repository.signup(name: name, email: email, password: password);
  }
}
