import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_notes_manager/data/datasources/note_remote_data_source.dart';
import 'package:firebase_notes_manager/data/repositories/note_repository_impl.dart';
import 'package:firebase_notes_manager/domain/entities/note.dart';
import 'package:firebase_notes_manager/domain/repositories/note_repository.dart';
import 'package:firebase_notes_manager/domain/usecases/add_note_usecase.dart';
import 'package:firebase_notes_manager/domain/usecases/delete_note_usecase.dart';
import 'package:firebase_notes_manager/domain/usecases/get_notes_usecase.dart';
import 'package:firebase_notes_manager/domain/usecases/update_note_usecase.dart';
import 'package:firebase_notes_manager/presentation/providers/auth_provider.dart';

final noteRepositoryProvider = Provider<NoteRepository>((ref) {
  return NoteRepositoryImpl(NoteRemoteDataSource());
});

final getNotesUseCaseProvider = Provider<GetNotesUseCase>((ref) {
  return GetNotesUseCase(ref.watch(noteRepositoryProvider));
});

final addNoteUseCaseProvider = Provider<AddNoteUseCase>((ref) {
  return AddNoteUseCase(ref.watch(noteRepositoryProvider));
});

final updateNoteUseCaseProvider = Provider<UpdateNoteUseCase>((ref) {
  return UpdateNoteUseCase(ref.watch(noteRepositoryProvider));
});

final deleteNoteUseCaseProvider = Provider<DeleteNoteUseCase>((ref) {
  return DeleteNoteUseCase(ref.watch(noteRepositoryProvider));
});

final notesStreamProvider = StreamProvider<List<Note>>((ref) {
  final userId = ref.watch(authStateProvider).valueOrNull?.uid;
  if (userId == null) return const Stream.empty();
  return ref.watch(getNotesUseCaseProvider).call(userId: userId);
});
