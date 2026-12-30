import 'package:flutter/foundation.dart';

import '../data/entry.dart';
import '../data/entry_repository.dart';

/// The one place that holds the diary's entries while the app runs.
class EntriesNotifier extends ChangeNotifier {
  EntriesNotifier(this._repository) {
    // TODO 1: Load entries from the repository.
    _entries.addAll(_repository.load());
  }

  final EntryRepository _repository;

  final List<Entry> _entries = [];

  /// The entries, the oldest first, as an unmodifiable list.
  List<Entry> get entries {
    // TODO 2: Prevent outside changes to the private list.
    return List.unmodifiable(_entries);
  }

  /// The entry with this [id], or null when no entry has it.
  Entry? entryById(int id) {
    for (final entry in _entries) {
      if (entry.id == id) {
        return entry;
      }
    }
    return null;
  }

  /// Adds a new entry.
  void add({
    required String title,
    required String body,
    required Mood mood,
  }) {
    _entries.add(
      Entry(
        id: _nextId(),
        title: title,
        body: body,
        date: DateTime.now(),
        mood: mood,
      ),
    );

    _repository.save(_entries);
    notifyListeners();
  }

  /// Updates an existing entry.
  void update(Entry changed) {
    // TODO 3: Find the entry with the matching ID.
    final index = _entries.indexWhere(
      (entry) => entry.id == changed.id,
    );

    if (index == -1) {
      return;
    }

    _entries[index] = changed;

    _repository.save(_entries);
    notifyListeners();
  }

  /// Deletes an entry.
  void delete(int id) {
    // TODO 4: Remove the matching entry.
    _entries.removeWhere((entry) => entry.id == id);

    _repository.save(_entries);
    notifyListeners();
  }

  /// Returns the next free ID.
  int _nextId() {
    var largest = 0;

    for (final entry in _entries) {
      if (entry.id > largest) {
        largest = entry.id;
      }
    }

    return largest + 1;
  }
}
