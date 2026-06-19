import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final recentlyViewedProvider =
    StateNotifierProvider<RecentlyViewedNotifier, List<String>>(
        (ref) => RecentlyViewedNotifier());

class RecentlyViewedNotifier extends StateNotifier<List<String>> {
  RecentlyViewedNotifier() : super([]) {
    _load();
  }

  static const _key = 'recently_viewed';
  static const _maxItems = 10;

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key);
    if (saved != null) {
      state = saved;
    }
  }

  Future<void> addLesson(String lessonId) async {
    final updated = List<String>.from(state);
    updated.remove(lessonId);
    updated.insert(0, lessonId);
    if (updated.length > _maxItems) {
      updated.removeRange(_maxItems, updated.length);
    }
    state = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, updated);
  }

  String? get lastViewed => state.isNotEmpty ? state.first : null;
}
