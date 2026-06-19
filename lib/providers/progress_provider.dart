import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final progressProvider =
    StateNotifierProvider<ProgressNotifier, Map<String, Set<String>>>(
        (ref) => ProgressNotifier());

class ProgressNotifier extends StateNotifier<Map<String, Set<String>>> {
  ProgressNotifier() : super({}) {
    _load();
  }

  static const _prefix = 'progress_';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) => k.startsWith(_prefix));
    final map = <String, Set<String>>{};
    for (final key in keys) {
      final moduleId = key.replaceFirst(_prefix, '');
      final lessons = prefs.getStringList(key);
      if (lessons != null) {
        map[moduleId] = lessons.toSet();
      }
    }
    state = map;
  }

  Future<void> markComplete(String moduleId, String lessonId) async {
    final updated = Map<String, Set<String>>.from(state);
    updated[moduleId] = Set<String>.from(updated[moduleId] ?? {})..add(lessonId);
    state = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        '$_prefix$moduleId', updated[moduleId]!.toList());
  }

  Future<void> markIncomplete(String moduleId, String lessonId) async {
    final updated = Map<String, Set<String>>.from(state);
    updated[moduleId] = Set<String>.from(updated[moduleId] ?? {})..remove(lessonId);
    state = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        '$_prefix$moduleId', updated[moduleId]!.toList());
  }

  bool isCompleted(String moduleId, String lessonId) {
    return state[moduleId]?.contains(lessonId) ?? false;
  }

  int completedCount(String moduleId) {
    return state[moduleId]?.length ?? 0;
  }

  double progressPercent(String moduleId, int totalLessons) {
    if (totalLessons == 0) return 0;
    return completedCount(moduleId) / totalLessons;
  }
}
