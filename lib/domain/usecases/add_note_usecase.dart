import 'package:firebase_notes_manager/domain/repositories/note_repository.dart';

class AddNoteUseCase {
  final NoteRepository _repository;

  AddNoteUseCase(this._repository);

  Future<void> call({required String userId, required String title, required String description}) {
    return _repository.addNote(userId: userId, title: title, description: description);
  }
}
