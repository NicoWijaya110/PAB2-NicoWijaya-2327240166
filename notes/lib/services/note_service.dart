import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note.dart';

class NoteService {
  final CollectionReference _notesCollection =
      FirebaseFirestore.instance.collection('notes');

  // Create
  Future<void> addNote(Note note) async {
    await _notesCollection.add(note.toMap());
  }

  // Read
  Stream<List<Note>> getNotes() {
    return _notesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Note.fromFirestore(doc)).toList();
    });
  }

  // Update
  Future<void> updateNote(Note note) async {
    await _notesCollection.doc(note.id).update({
      'title': note.title,
      'description': note.description,
      'imageBase64': note.imageBase64,
    });
  }

  // Delete
  Future<void> deleteNote(String id) async {
    await _notesCollection.doc(id).delete();
  }
}
