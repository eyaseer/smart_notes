import 'package:hive_flutter/hive_flutter.dart';
import '../models/note_model.dart';

/// Database service for managing notes using Hive local database
class DatabaseService {
  static const String _notesBoxName = 'notes';
  late Box<Map<dynamic, dynamic>> _notesBox;

  /// Initialize the database
  Future<void> init() async {
    await Hive.initFlutter();
    _notesBox = await Hive.openBox(_notesBoxName);
  }

  /// Add or update a note
  Future<void> saveNote(Note note) async {
    await _notesBox.put(note.id, note.toMap());
  }

  /// Get a note by ID
  Future<Note?> getNote(String id) async {
    final data = _notesBox.get(id);
    if (data == null) return null;
    try {
      return Note.fromMap(Map<String, dynamic>.from(data));
    } catch (e) {
      print('Error getting note: $e');
      return null;
    }
  }

  /// Get all notes
  Future<List<Note>> getAllNotes() async {
    try {
      final notes = <Note>[];
      for (var value in _notesBox.values) {
        notes.add(Note.fromMap(Map<String, dynamic>.from(value)));
      }
      // Sort by updated date (newest first)
      notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return notes;
    } catch (e) {
      print('Error getting all notes: $e');
      return [];
    }
  }

  /// Get pinned notes
  Future<List<Note>> getPinnedNotes() async {
    try {
      final notes = await getAllNotes();
      return notes.where((note) => note.isPinned).toList();
    } catch (e) {
      print('Error getting pinned notes: $e');
      return [];
    }
  }

  /// Search notes by title or content
  Future<List<Note>> searchNotes(String query) async {
    try {
      final notes = await getAllNotes();
      final lowerQuery = query.toLowerCase();
      return notes
          .where((note) =>
              note.title.toLowerCase().contains(lowerQuery) ||
              note.content.toLowerCase().contains(lowerQuery))
          .toList();
    } catch (e) {
      print('Error searching notes: $e');
      return [];
    }
  }

  /// Filter notes by date range
  Future<List<Note>> filterNotesByDate(DateTime startDate, DateTime endDate) async {
    try {
      final notes = await getAllNotes();
      return notes
          .where((note) =>
              note.createdAt.isAfter(startDate) &&
              note.createdAt.isBefore(endDate.add(Duration(days: 1))))
          .toList();
    } catch (e) {
      print('Error filtering notes by date: $e');
      return [];
    }
  }

  /// Delete a note
  Future<void> deleteNote(String id) async {
    await _notesBox.delete(id);
  }

  /// Delete all notes
  Future<void> deleteAllNotes() async {
    await _notesBox.clear();
  }

  /// Get total notes count
  Future<int> getNotesCount() async {
    return _notesBox.length;
  }

  /// Get notes by tag
  Future<List<Note>> getNotesByTag(String tag) async {
    try {
      final notes = await getAllNotes();
      return notes.where((note) => note.tags.contains(tag)).toList();
    } catch (e) {
      print('Error getting notes by tag: $e');
      return [];
    }
  }

  /// Toggle pin status
  Future<void> togglePin(String id) async {
    final note = await getNote(id);
    if (note != null) {
      final updatedNote = note.copyWith(isPinned: !note.isPinned);
      await saveNote(updatedNote);
    }
  }

  /// Close the database
  Future<void> close() async {
    await _notesBox.close();
  }
}
