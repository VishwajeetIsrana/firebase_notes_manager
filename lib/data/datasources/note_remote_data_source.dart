import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_notes_manager/core/constants/app_constants.dart';
import 'package:firebase_notes_manager/data/models/note_model.dart';

class NoteRemoteDataSource {
  final FirebaseFirestore _firestore;
  final Uuid _uuid;

  NoteRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _uuid = const Uuid();

  Stream<List<NoteModel>> getNotes({required String userId}) {
    return _firestore
        .collection(AppConstants.notesCollection)
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final notes = snapshot.docs.map((doc) => NoteModel.fromFirestore(doc)).toList();
      notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return notes;
    });
  }

  Future<void> addNote({required String userId, required String title, required String description}) async {
    final now = DateTime.now();
    final note = NoteModel(
      id: _uuid.v4(),
      userId: userId,
      title: title,
      description: description,
      createdAt: now,
      updatedAt: now,
    );
    await _firestore
        .collection(AppConstants.notesCollection)
        .doc(note.id)
        .set(note.toFirestore());
  }

  Future<void> updateNote({required NoteModel note}) async {
    await _firestore
        .collection(AppConstants.notesCollection)
        .doc(note.id)
        .update(note.toFirestore());
  }

  Future<void> deleteNote({required String noteId}) async {
    await _firestore
        .collection(AppConstants.notesCollection)
        .doc(noteId)
        .delete();
  }
}
