import 'package:design_for_life/core/widgets/dfl_module_scaffold.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_mode_bloc.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_personal_notes_cubit.dart';
import 'package:design_for_life/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockStorage extends Mock implements Storage {}

/// Wechselt man zwischen zwei Einheiten desselben Moduls, behält Flutter den
/// State des Scaffolds. Die Leiter-Infos müssen trotzdem zur neuen Einheit
/// wechseln (vorher blieben die der ersten Einheit stehen).
void main() {
  setUp(() {
    final storage = _MockStorage();
    when(() => storage.read(any())).thenReturn(null);
    when(() => storage.read('LeaderModeBloc')).thenReturn({'isUnlocked': true});
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    HydratedBloc.storage = storage;
  });

  testWidgets('leader notes follow the selected unit', (tester) async {
    final unit = ValueNotifier<String>('session_1');

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => LeaderModeBloc()),
          BlocProvider(create: (_) => LeaderPersonalNotesCubit()),
        ],
        child: MaterialApp(
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ValueListenableBuilder<String>(
            valueListenable: unit,
            builder: (_, id, _) => DflModuleScaffold(
              title: id,
              editor: const SizedBox(),
              result: const SizedBox(),
              leaderNoteSessionId: id,
            ),
          ),
        ),
      ),
    );

    Future<void> settle() async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();
      }
    }

    await settle();
    await tester.tap(find.byIcon(Icons.menu_book_outlined));
    await tester.pump();
    expect(find.textContaining('Einführung in den Kurs'), findsWidgets);

    // Eigene Notiz zu Einheit Eins.
    await tester.tap(find.text('Meine Notizen'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Beamer testen');
    await tester.pump();
    expect(find.text('Beamer testen'), findsOneWidget);

    unit.value = 'session_4';
    await settle();
    expect(find.textContaining('Einführung in den Kurs'), findsNothing);
    expect(find.textContaining('Auf gar keinen Fall'), findsWidgets);
    // Die Notiz gehört zu Einheit Eins, nicht zu Einheit Drei.
    expect(find.text('Beamer testen'), findsNothing);

    unit.value = 'session_1';
    await settle();
    expect(find.text('Beamer testen'), findsOneWidget);
  });
}
