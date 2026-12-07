import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:design_for_life/features/timeline/models/dfl_session.dart';
import 'package:design_for_life/features/timeline/services/timeline_module_registry.dart';

void main() {
  group('timeline config', () {
    test(
      'has synthesis ordered before imagine and excludes removed session8 title key',
      () {
        final configFile = File('assets/config/timeline_config.json');
        final decoded =
            jsonDecode(configFile.readAsStringSync()) as Map<String, dynamic>;
        final sessions = (decoded['sessions'] as List<dynamic>)
            .map((item) => Map<String, dynamic>.from(item as Map))
            .toList();

        final moduleIds = sessions
            .map((session) => session['moduleId'] as String)
            .toList();
        final synthesisIndex = moduleIds.indexOf('module_synthesis');
        final imagineIndex = moduleIds.indexOf('module_imagine');

        expect(synthesisIndex, greaterThanOrEqualTo(0));
        expect(imagineIndex, greaterThanOrEqualTo(0));
        expect(synthesisIndex, lessThan(imagineIndex));
        expect(moduleIds, isNot(contains('module_future_idea')));
        expect(
          sessions.any((session) => session['titleKey'] == 'session8Title'),
          isFalse,
        );
      },
    );

    test('only uses localization keys supported by the timeline resolver', () {
      final configFile = File('assets/config/timeline_config.json');
      final decoded =
          jsonDecode(configFile.readAsStringSync()) as Map<String, dynamic>;
      final sessions = (decoded['sessions'] as List<dynamic>)
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();

      const supportedKeys = {
        'session1Title',
        'session1Desc',
        'session2Title',
        'session2Desc',
        'session3Title',
        'session3Desc',
        'session4Title',
        'session4Desc',
        'session5Title',
        'session5Desc',
        'session6Title',
        'session6Desc',
        'session7Title',
        'session7Desc',
        'timelineSynthesisTitle',
        'timelineSynthesisDesc',
        'timelineImagineTitle',
        'timelineImagineDesc',
        'session9Title',
        'session9Desc',
        'session10Title',
        'session10Desc',
        'session11Title',
        'session12Title',
        'session13Title',
        'session13Desc',
        'session14Title',
        'session14Desc',
      };

      for (final session in sessions) {
        expect(supportedKeys, contains(session['titleKey']));
        final descriptionKey = session['descriptionKey'];
        if (descriptionKey != null) {
          expect(supportedKeys, contains(descriptionKey));
        }
      }
    });
  });

  group('timeline module registry', () {
    test('maps synthesis and imagine modules through module ids', () {
      const synthesis = DflSession(
        id: 'session_synthesis',
        title: 'Connections',
        type: SessionType.groupWork,
        moduleId: 'module_synthesis',
        moduleSessionId: 'session_synthesis',
      );
      const imagine = DflSession(
        id: 'session_imagine',
        title: 'Imagine',
        type: SessionType.groupWork,
        moduleId: 'module_imagine',
        moduleSessionId: 'session_imagine',
      );

      final synthesisRoute = TimelineModuleRegistry.buildRoute(synthesis);
      final imagineRoute = TimelineModuleRegistry.buildRoute(
        imagine,
        resultMode: true,
      );

      expect(synthesisRoute, startsWith('synthesis?title='));
      expect(synthesisRoute, contains('giftsSession=session_5'));
      expect(synthesisRoute, contains('prayerSession=session_7'));
      expect(synthesisRoute, contains('goalsSession=session_10'));
      expect(imagineRoute, startsWith('imagine/session_imagine?title='));
      expect(imagineRoute, contains('mode=result'));
    });

    test('notes route carries the unit id for its leader notes', () {
      // Einheit Drei speichert ihre Notizen unter session_3, ihre
      // Leiter-Infos hängen aber an session_4 (session_3 ist der Lebensbaum).
      const unitThree = DflSession(
        id: 'session_4',
        title: 'Einheit Drei',
        type: SessionType.lecture,
        moduleId: 'module_notes',
        moduleSessionId: 'session_3',
      );
      final route = TimelineModuleRegistry.buildRoute(unitThree)!;
      expect(route, startsWith('notes/session_3?'));
      expect(Uri.parse(route).queryParameters['leaderSession'], 'session_4');
    });

    test('each unit with leader notes resolves to its own leader notes', () {
      final config =
          jsonDecode(
                File('assets/config/timeline_config.json').readAsStringSync(),
              )
              as Map<String, dynamic>;
      final leaderNotes =
          jsonDecode(
                File('assets/data/leader_notes_de.json').readAsStringSync(),
              )
              as Map<String, dynamic>;
      for (final raw in config['sessions'] as List<dynamic>) {
        final session = Map<String, dynamic>.from(raw as Map);
        final id = session['id'] as String;
        if (!leaderNotes.containsKey(id)) continue;
        final moduleId = session['moduleId'] as String;
        final dataId = session['moduleSessionId'] as String? ?? id;
        // Nur das Notiz-Modul reicht die Einheit-ID extra durch (siehe
        // Test oben); alle anderen Module schlagen die Leiter-Infos unter
        // ihrer Daten-ID nach - die muss dann zur Einheit passen.
        if (moduleId == 'module_notes') continue;
        expect(
          dataId,
          id,
          reason:
              '$id ($moduleId) would show the leader notes of $dataId instead',
        );
      }
    });
  });
}
