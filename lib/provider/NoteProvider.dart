import 'package:flutter/material.dart';
import 'package:simple_notes_app/database/DatabaseHelper.dart';
import 'package:simple_notes_app/model/note_model.dart';

class Noteprovider extends ChangeNotifier {
  List<NoteModel> _notes = [];
  bool _isLoading = true;
  List<NoteModel> get notes => _notes;
  bool get isLoading => _isLoading;

  Future<void> loadsNotes() async {
    try {
      setLoading(true);
      _notes = await DatabaseHelper.instance.readAll();
    } catch (e) {
      print('loi khi load database: ${e}');
    } finally {
      setLoading(false);
    }
  }

  Future<void> addNotes(NoteModel note) async{
    try {
      setLoading(true);
      int check = await DatabaseHelper.instance.create(note);
      await loadsNotes();
    } catch (e) {
      print('loi khi tao note moi ${e}');
    } finally {
      setLoading(false);
    }
  }

  Future<void> uppdateNotes(NoteModel note) async{
    try {
      setLoading(true);
      int check = await DatabaseHelper.instance.update(note);
      await loadsNotes();
    } catch (e) {
      print('loi khi sua note moi ${e}');
    } finally {
      setLoading(false);
    }
  }

  Future<void> deleteNotes(NoteModel note) async{
    try {
      setLoading(true);
      if(note != null) {
        int check = await DatabaseHelper.instance.delete(note.id);
      }
      await loadsNotes();
    } catch (e) {
      print('loi khi xoa note ${e}');
    } finally {
      setLoading(false);
    }
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

}