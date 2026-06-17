import 'package:firebase_notes_manager/domain/repositories/note_repository.dart';

class DeleteNoteUseCase {
  final NoteRepository _repository;

  DeleteNoteUseCase(this._repository);

  Future<void> call({required String noteId}) {
    return _repository.deleteNote(noteId: noteId);
  }
}
