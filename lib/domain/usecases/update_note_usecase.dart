import 'package:firebase_notes_manager/domain/entities/note.dart';
import 'package:firebase_notes_manager/domain/repositories/note_repository.dart';

class UpdateNoteUseCase {
  final NoteRepository _repository;

  UpdateNoteUseCase(this._repository);

  Future<void> call({required Note note}) {
    return _repository.updateNote(note: note);
  }
}
