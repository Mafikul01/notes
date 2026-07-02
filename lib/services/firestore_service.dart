import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note_model.dart';

class FirestoreService {
  final CollectionReference _notesCollection =
      FirebaseFirestore.instance.collection('notes');

  // Create
  Future<void> addNote(NoteModel note) async {
    try {
      await _notesCollection.add(note.toFirestore());
    } catch (e) {
      throw Exception('Failed to add note: $e');
    }
  }

  // Read (Stream)
  Stream<List<NoteModel>> getNotes() {
    return _notesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => NoteModel.fromFirestore(doc)).toList();
    });
  }

  // Update
  Future<void> updateNote(NoteModel note) async {
    if (note.id == null) return;
    try {
      await _notesCollection.doc(note.id).update(note.toFirestore());
    } catch (e) {
      throw Exception('Failed to update note: $e');
    }
  }

  // Delete
  Future<void> deleteNote(String id) async {
    try {
      await _notesCollection.doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete note: $e');
    }
  }
}
