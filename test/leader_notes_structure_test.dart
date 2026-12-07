import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Struktur der Leiternotizen (#83): Alle Sprachen sind gleich aufgebaut, und
/// die Gruppenarbeiten stehen in den Modulen, in denen sie stattfinden.
void main() {
  Map<String, dynamic> load(String lang) =>
      jsonDecode(File('assets/data/leader_notes_$lang.json').readAsStringSync())
          as Map<String, dynamic>;

  List<String> shape(Map<String, dynamic> notes) => [
    for (final entry in notes.entries)
      if (!entry.key.startsWith('_'))
        for (final section in (entry.value as Map)['sections'] as List)
          '${entry.key}: '
              '${[for (final b in (section as Map)['blocks'] as List) (b as Map)['type']].join(',')}',
  ];

  final de = load('de');
  final languages = Directory('assets/data')
      .listSync()
      .map((f) => f.uri.pathSegments.last)
      .where((n) => n.startsWith('leader_notes_') && n.endsWith('.json'))
      .map((n) => n.substring('leader_notes_'.length, n.length - 5))
      .toList();

  test('every language has the same units, sections and block types', () {
    for (final lang in languages) {
      expect(shape(load(lang)), shape(de), reason: 'leader_notes_$lang.json');
    }
  });

  test('every unit is shown as collapsible sections', () {
    for (final lang in languages) {
      load(lang).forEach((id, session) {
        if (id.startsWith('_')) return;
        expect((session as Map)['collapsible'], isTrue, reason: '$lang/$id');
      });
    }
  });

  test('group work sits in the modules where it happens', () {
    String text(String id) => jsonEncode(de[id]);
    // Lebensbaum: Einführung und Gruppenarbeit im Lebensbaum-Modul.
    expect(text('session_3'), contains('Beispiel Lebensbaum zeigen'));
    expect(text('session_2'), isNot(contains('Beispiel Lebensbaum zeigen')));
    // Das große Bild: in Verknüpfungen statt in Einheit Drei.
    expect(text('session_synthesis'), contains('Das große Bild'));
    // Davor der Josef-Input (Leiterheft „Einheit fünf: das große Bild
    // zusammensetzen“).
    final synthesis = (de['session_synthesis'] as Map)['sections'] as List;
    expect((synthesis.first as Map)['heading'], contains('Josef'));
    expect(text('session_4'), isNot(contains('Lebensbaum')));
    // Gebetseindrücke besprechen: im Hörenden Gebet statt in Einheit Fünf.
    expect(text('session_7'), contains('Gebetszeit am letzten Abend'));
    expect(text('session_9'), isNot(contains('Gebetszeit am letzten Abend')));
  });
}
