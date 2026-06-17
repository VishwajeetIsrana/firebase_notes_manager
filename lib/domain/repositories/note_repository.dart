import 'package:firebase_notes_manager/domain/entities/note.dart';

abstract class NoteRepository {
  Stream<List<Note>> getNotes({required String userId});
  Future<void> addNote({required String userId, required String title, required String description});
  Future<void> updateNote({required Note note});
  Future<void> deleteNote({required String noteId});
}
