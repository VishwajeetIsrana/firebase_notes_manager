import 'package:firebase_notes_manager/data/datasources/note_remote_data_source.dart';
import 'package:firebase_notes_manager/data/models/note_model.dart';
import 'package:firebase_notes_manager/domain/entities/note.dart';
import 'package:firebase_notes_manager/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteRemoteDataSource _remoteDataSource;

  NoteRepositoryImpl(this._remoteDataSource);

  @override
  Stream<List<Note>> getNotes({required String userId}) {
    return _remoteDataSource.getNotes(userId: userId).map((models) {
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<void> addNote({required String userId, required String title, required String description}) {
    return _remoteDataSource.addNote(userId: userId, title: title, description: description);
  }

  @override
  Future<void> updateNote({required Note note}) async {
    final model = NoteModel(
      id: note.id,
      userId: note.userId,
      title: note.title,
      description: note.description,
      createdAt: note.createdAt,
      updatedAt: DateTime.now(),
    );
    return _remoteDataSource.updateNote(note: model);
  }

  @override
  Future<void> deleteNote({required String noteId}) {
    return _remoteDataSource.deleteNote(noteId: noteId);
  }
}
