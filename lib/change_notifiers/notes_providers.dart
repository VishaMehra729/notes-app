import 'package:flutter/material.dart';
import 'package:notesapp/core/extensions.dart';

import '../enums/order_option.dart';
import '../models/note.dart';

class NotesProviders extends ChangeNotifier {
  final List<Note> _notes = [];
  List<Note> get notes =>
      [..._searchTerm.isEmpty ? _notes : _notes.where(_test)]..sort(_compare);

  bool _test(Note note) {
    final term = _searchTerm.toLowerCase().trim();
    final title = note.title?.toLowerCase() ?? '';
    final content = note.content?.toLowerCase() ?? '';
    final tags = note.tags?.map((e) => e.toLowerCase()).toList() ?? [];
    return title.contains(term) ||
        content.contains(term) ||
        tags.deepContains(term);
  }

  int _compare(Note note1, note2) {
    return orderBy == OrderOptions.dateModified
        ? _isDescending
            ? note2.dateModified.compareTo(note1.dateModified)
            : note1.dateModified.compareTo(note2.dateModified)
        : _isDescending
            ? note2.dateCreated.compareTo(note1.dateCreated)
            : note1.dateCreated.compareTo(note2.dateCreated);
  }

  void addNote(Note note) {
    _notes.add(note);
    notifyListeners();
  }

  void updateNote(Note note) {
    final index =
        _notes.indexWhere((element) => element.dateCreated == note.dateCreated);
    _notes[index] = note;
    notifyListeners();
  }

  void deleteNote(Note note) {
    _notes.remove(note);
    notifyListeners();
  }

  OrderOptions _orderBy = OrderOptions.dateModified;
  set orderBy(OrderOptions value) {
    _orderBy = value;
    notifyListeners();
  }

  OrderOptions get orderBy => _orderBy;

  bool _isDescending = true;
  set isDesending(bool value) {
    _isDescending = value;
    notifyListeners();
  }

  bool get isDesending => _isDescending;

  bool _isGrid = true;
  set isGrid(bool value) {
    _isGrid = value;
    notifyListeners();
  }

  bool get isGrid => _isGrid;

  String _searchTerm = '';
  set searchTerm(String value) {
    _searchTerm = value;
    notifyListeners();
  }

  String get searchTerm => _searchTerm;
}
