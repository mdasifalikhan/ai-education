import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final bookmarkProvider =
    StateNotifierProvider<BookmarkNotifier, Set<String>>((ref) => BookmarkNotifier());

class BookmarkNotifier extends StateNotifier<Set<String>> {
  BookmarkNotifier() : super({}) {
    _load();
  }

  static const _key = 'bookmarked_lessons';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key);
    if (saved != null) {
      state = saved.toSet();
    }
  }

  Future<void> toggle(String lessonId) async {
    final updated = Set<String>.from(state);
    if (updated.contains(lessonId)) {
      updated.remove(lessonId);
    } else {
      updated.add(lessonId);
    }
    state = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, updated.toList());
  }

  bool isBookmarked(String lessonId) => state.contains(lessonId);
}
