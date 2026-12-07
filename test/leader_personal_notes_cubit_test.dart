import 'package:design_for_life/features/leader_notes/bloc/leader_personal_notes_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockStorage extends Mock implements Storage {}

void main() {
  setUp(() {
    final storage = _MockStorage();
    when(() => storage.read(any())).thenReturn(null);
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    HydratedBloc.storage = storage;
  });

  test('stores notes per unit and removes empty ones', () {
    final cubit = LeaderPersonalNotesCubit();
    cubit.setNote('session_1', 'Beamer testen');
    cubit.setNote('session_4', 'Fragebögen mitbringen');
    expect(cubit.noteFor('session_1'), 'Beamer testen');
    expect(cubit.noteFor('session_4'), 'Fragebögen mitbringen');
    expect(cubit.noteFor('session_9'), '');

    cubit.setNote('session_1', '   ');
    expect(cubit.state.containsKey('session_1'), isFalse);
  });

  test('survives a JSON round trip and ignores broken data', () {
    final cubit = LeaderPersonalNotesCubit();
    const notes = {'session_1': 'a', 'session_synthesis': 'b'};
    expect(cubit.fromJson(cubit.toJson(notes)!), notes);
    expect(cubit.fromJson({'notes': 'kaputt'}), isNull);
    expect(
      cubit.fromJson({
        'notes': {'session_1': 'ok', 'session_2': 42},
      }),
      {'session_1': 'ok'},
    );
  });
}
