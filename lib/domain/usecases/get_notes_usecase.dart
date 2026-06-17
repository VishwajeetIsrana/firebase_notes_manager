import 'dart:async';
import 'package:firebase_notes_manager/domain/entities/note.dart';
import 'package:firebase_notes_manager/domain/repositories/note_repository.dart';

class GetNotesUseCase {
  final NoteRepository _repository;

  GetNotesUseCase(this._repository);

  Stream<List<Note>> call({required String userId}) {
    return _repository.getNotes(userId: userId);
  }
}
