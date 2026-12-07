import 'package:design_for_life/core/widgets/dfl_module_scaffold.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_checklist_cubit.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_mode_bloc.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_personal_notes_cubit.dart';
import 'package:design_for_life/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockStorage extends Mock implements Storage {}

void main() {
  setUp(() {
    final storage = _MockStorage();
    when(() => storage.read(any())).thenReturn(null);
    when(() => storage.read('LeaderModeBloc')).thenReturn({'isUnlocked': true});
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    HydratedBloc.storage = storage;
  });

  // Aufklappen eines Abschnitts mit Eingabefeld stürzte ab (bool aus PageStorage
  // als Scroll-Position gelesen).
  testWidgets('expanding a leader checklist section does not throw', (
    tester,
  ) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => LeaderModeBloc()),
          BlocProvider(create: (_) => LeaderChecklistCubit()),
          BlocProvider(create: (_) => LeaderPersonalNotesCubit()),
        ],
        child: MaterialApp(
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const DflModuleScaffold(
            title: 'x',
            editor: SizedBox(),
            result: SizedBox(),
            leaderNoteSessionId: 'session_checklist',
          ),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }
    await tester.tap(find.byIcon(Icons.menu_book_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vorbereitungs-Zeitplan'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsWidgets);
  });
}
