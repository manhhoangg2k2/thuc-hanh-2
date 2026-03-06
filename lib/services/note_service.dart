import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NoteService {
  static const String _notesKey = 'smart_notes';
  
  static Future<List<Note>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? notesJson = prefs.getString(_notesKey);
    if (notesJson == null || notesJson.isEmpty) {
      return [];
    }
    return Note.decodeNotes(notesJson);
  }

  static Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final String notesJson = Note.encodeNotes(notes);
    await prefs.setString(_notesKey, notesJson);
  }

  static Future<void> addNote(Note note) async {
    final notes = await loadNotes();
    notes.insert(0, note);
    await saveNotes(notes);
  }

  static Future<void> updateNote(Note updatedNote) async {
    final notes = await loadNotes();
    final index = notes.indexWhere((note) => note.id == updatedNote.id);
    if (index != -1) {
      notes[index] = updatedNote;
      await saveNotes(notes);
    }
  }

  static Future<void> deleteNote(String noteId) async {
    final notes = await loadNotes();
    notes.removeWhere((note) => note.id == noteId);
    await saveNotes(notes);
  }

  static Future<Note?> getNoteById(String noteId) async {
    final notes = await loadNotes();
    try {
      return notes.firstWhere((note) => note.id == noteId);
    } catch (e) {
      return null;
    }
  }
}
