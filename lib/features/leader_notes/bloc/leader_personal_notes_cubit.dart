import 'package:hydrated_bloc/hydrated_bloc.dart';

/// Eigene Notizen des Leiters je Einheit („Meine Notizen“ unter den
/// Leiter-Infos). Rein lokal gespeichert wie alles andere, kommt mit in die
/// Sicherungsdatei und wird von „Alle Daten löschen“ entfernt.
///
/// Schlüssel ist die Einheit-ID aus timeline_config.json (z. B. "session_4"),
/// also unabhängig von Sprache und Aufbau der Leiter-Infos.
class LeaderPersonalNotesCubit extends HydratedCubit<Map<String, String>> {
  /// Fester Speicherschlüssel: Der Standard (runtimeType) wird im
  /// Web-Release minifiziert und ändert sich mit jedem Build.
  @override
  String get storagePrefix => 'LeaderPersonalNotesCubit';

  LeaderPersonalNotesCubit() : super(const <String, String>{});

  String noteFor(String sessionId) => state[sessionId] ?? '';

  /// Speichert den Text; leerer Text entfernt die Notiz.
  void setNote(String sessionId, String text) {
    if (noteFor(sessionId) == text) return;
    final next = {...state};
    if (text.trim().isEmpty) {
      next.remove(sessionId);
    } else {
      next[sessionId] = text;
    }
    emit(next);
  }

  @override
  Map<String, String>? fromJson(Map<String, dynamic> json) {
    final notes = json['notes'];
    if (notes is! Map) return null;
    return {
      for (final entry in notes.entries)
        if (entry.key is String && entry.value is String)
          entry.key as String: entry.value as String,
    };
  }

  @override
  Map<String, dynamic>? toJson(Map<String, String> state) => {'notes': state};
}
