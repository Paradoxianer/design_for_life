import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:design_for_life/core/blocs/language_cubit.dart';
import 'package:design_for_life/features/checklist/bloc/checklist_bloc.dart';
import 'package:design_for_life/features/feedback/bloc/feedback_bloc.dart';
import 'package:design_for_life/features/feedback/repositories/feedback_questions_repository.dart';
import 'package:design_for_life/features/goals/bloc/goals_bloc.dart';
import 'package:design_for_life/features/group_photo/bloc/group_photo_bloc.dart';
import 'package:design_for_life/features/imagine/bloc/imagine_bloc.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_checklist_cubit.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_mode_bloc.dart';
import 'package:design_for_life/features/leader_notes/bloc/leader_personal_notes_cubit.dart';
import 'package:design_for_life/features/life_tree/bloc/life_tree_bloc.dart';
import 'package:design_for_life/features/listening_prayer/bloc/listening_prayer_bloc.dart';
import 'package:design_for_life/features/notes/bloc/notes_bloc.dart';
import 'package:design_for_life/features/personal_style/bloc/personal_style_bloc.dart';
import 'package:design_for_life/features/personal_style/repositories/personal_style_repository.dart';
import 'package:design_for_life/features/privacy/privacy_notice_cubit.dart';
import 'package:design_for_life/features/spiritual_gifts/bloc/gift_reference_answer_bloc.dart';
import 'package:design_for_life/features/spiritual_gifts/bloc/spiritual_gifts_bloc.dart';
import 'package:design_for_life/features/spiritual_gifts/repositories/gifts_repository.dart';
import 'package:design_for_life/features/synthesis/bloc/synthesis_bloc.dart';
import 'package:design_for_life/features/timeline/bloc/timeline_module_filter_bloc.dart';
import 'package:design_for_life/features/values/bloc/values_bloc.dart';

class _MockStorage extends Mock implements Storage {}

/// Im Web-Release-Build ist runtimeType minifiziert und ändert sich mit jedem
/// Build. Die Speicherschlüssel müssen deshalb fest im Code stehen - sonst
/// verliert jeder Deploy die gespeicherten Daten (und der Datenschutz-Hinweis
/// erscheint wieder). Die Namen müssen außerdem zu AppBackupService passen.
void main() {
  setUp(() {
    final storage = _MockStorage();
    when(() => storage.read(any())).thenReturn(null);
    when(() => storage.write(any(), any())).thenAnswer((_) async {});
    HydratedBloc.storage = storage;
  });

  test('every hydrated bloc uses a fixed storage key', () {
    final blocs = <String, HydratedMixin<dynamic>>{
      'NotesBloc': NotesBloc(),
      'ListeningPrayerBloc': ListeningPrayerBloc(),
      'GoalsBloc': GoalsBloc(),
      'SpiritualGiftsBloc': SpiritualGiftsBloc(repository: GiftsRepository()),
      'GiftReferenceAnswerBloc': GiftReferenceAnswerBloc(),
      'ValuesBloc': ValuesBloc(),
      'FeedbackBloc': FeedbackBloc(repository: FeedbackQuestionsRepository()),
      'PersonalStyleBloc': PersonalStyleBloc(
        repository: PersonalStyleRepository(),
      ),
      'ImagineBloc': ImagineBloc(),
      'LifeTreeBloc': LifeTreeBloc(),
      'SynthesisBloc': SynthesisBloc(),
      'GroupPhotoBloc': GroupPhotoBloc(),
      'TimelineModuleFilterBloc': TimelineModuleFilterBloc(),
      'LeaderModeBloc': LeaderModeBloc(),
      'ChecklistBloc': ChecklistBloc(),
      'LeaderChecklistCubit': LeaderChecklistCubit(),
      'LeaderPersonalNotesCubit': LeaderPersonalNotesCubit(),
      'LanguageCubit': LanguageCubit(),
      'PrivacyNoticeCubit': PrivacyNoticeCubit(),
    };
    blocs.forEach((name, bloc) {
      expect(bloc.storagePrefix, name, reason: '$name: storagePrefix');
      expect(bloc.storageToken, name, reason: '$name: storageToken');
    });
  });
}
