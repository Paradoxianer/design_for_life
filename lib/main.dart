import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:design_for_life/l10n/generated/app_localizations.dart';

import 'core/services/deep_link_service.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/adaptive_navigation_shell.dart';
import 'core/widgets/restart_widget.dart';
import 'features/timeline/bloc/timeline_module_filter_bloc.dart';
import 'features/timeline/screens/timeline_screen.dart';
import 'features/notes/screens/notes_screen.dart';
import 'features/notes/bloc/notes_bloc.dart';
import 'features/listening_prayer/bloc/listening_prayer_bloc.dart';
import 'features/listening_prayer/screens/listening_prayer_screen.dart';
import 'features/goals/bloc/goals_bloc.dart';
import 'features/goals/screens/goals_screen.dart';
import 'features/spiritual_gifts/bloc/gift_reference_answer_bloc.dart';
import 'features/spiritual_gifts/bloc/spiritual_gifts_bloc.dart';
import 'features/spiritual_gifts/repositories/gifts_repository.dart';
import 'features/spiritual_gifts/screens/gift_reference_screen.dart';
import 'features/spiritual_gifts/screens/spiritual_gifts_screen.dart';
import 'features/spiritual_gifts/services/gift_reference_link_service.dart';
import 'features/values/bloc/values_bloc.dart';
import 'features/values/screens/values_assessment_screen.dart';
import 'features/feedback/bloc/feedback_bloc.dart';
import 'features/feedback/repositories/feedback_questions_repository.dart';
import 'features/feedback/screens/feedback_screen.dart';
import 'features/personal_style/bloc/personal_style_bloc.dart';
import 'features/personal_style/repositories/personal_style_repository.dart';
import 'features/personal_style/screens/personal_style_screen.dart';
import 'features/imagine/bloc/imagine_bloc.dart';
import 'features/imagine/screens/imagine_screen.dart';
import 'features/life_tree/bloc/life_tree_bloc.dart';
import 'features/life_tree/screens/life_tree_screen.dart';
import 'features/synthesis/bloc/synthesis_bloc.dart';
import 'features/synthesis/screens/synthesis_screen.dart';
import 'features/group_photo/bloc/group_photo_bloc.dart';
import 'features/group_photo/screens/group_photo_screen.dart';
import 'features/export/screens/export_screen.dart';
import 'features/backup/screens/backup_screen.dart';
import 'features/privacy/privacy_notice_cubit.dart';
import 'features/privacy/privacy_notice_gate.dart';
import 'features/privacy/privacy_screen.dart';
import 'features/leader_notes/bloc/leader_checklist_cubit.dart';
import 'features/leader_notes/bloc/leader_personal_notes_cubit.dart';
import 'core/blocs/language_cubit.dart';
import 'features/leader_notes/bloc/leader_mode_bloc.dart';
import 'features/leader_notes/screens/leader_materials_screen.dart';
import 'features/checklist/bloc/checklist_bloc.dart';
import 'features/checklist/screens/checklist_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorage.webStorageDirectory
        : await getApplicationDocumentsDirectory(),
  );

  final giftsRepository = GiftsRepository();
  final feedbackQuestionsRepository = FeedbackQuestionsRepository();
  final personalStyleRepository = PersonalStyleRepository();

  runApp(
    RestartWidget(
      // A backup import (#84) writes fresh HydratedBloc storage and then
      // triggers RestartWidget.restartApp() to rebuild everything below -
      // that only picks up the new data if the BlocProviders themselves
      // (not just DflApp) are inside the restarted subtree.
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => NotesBloc()),
          BlocProvider(create: (context) => ListeningPrayerBloc()),
          BlocProvider(create: (context) => GoalsBloc()),
          BlocProvider(
            create: (context) =>
                SpiritualGiftsBloc(repository: giftsRepository),
          ),
          BlocProvider(create: (context) => GiftReferenceAnswerBloc()),
          BlocProvider(create: (context) => ValuesBloc()),
          BlocProvider(
            create: (context) =>
                FeedbackBloc(repository: feedbackQuestionsRepository),
          ),
          BlocProvider(
            create: (context) =>
                PersonalStyleBloc(repository: personalStyleRepository),
          ),
          BlocProvider(create: (context) => ImagineBloc()),
          BlocProvider(create: (context) => LifeTreeBloc()),
          BlocProvider(create: (context) => SynthesisBloc()),
          BlocProvider(create: (context) => GroupPhotoBloc()),
          BlocProvider(create: (context) => TimelineModuleFilterBloc()),
          BlocProvider(create: (context) => LeaderModeBloc()),
          BlocProvider(create: (context) => LanguageCubit()),
          BlocProvider(create: (context) => PrivacyNoticeCubit()),
          BlocProvider(create: (context) => LeaderChecklistCubit()),
          BlocProvider(create: (context) => LeaderPersonalNotesCubit()),
          BlocProvider(create: (context) => ChecklistBloc()),
        ],
        child: const DflApp(),
      ),
    ),
  );
}

class DflApp extends StatefulWidget {
  final String? forcedLocale;

  const DflApp({super.key, this.forcedLocale});

  @override
  State<DflApp> createState() => _DflAppState();
}

class _DflAppState extends State<DflApp> {
  // Built once (not per build()) so the deep-link listener below can push
  // navigations into the same router instance a link arrives while the app
  // is already running (#49).
  late final GoRouter _router = GoRouter(
    initialLocation: '/',
    routes: [
      // Wraps every route in AdaptiveNavigationShell (#40): on large
      // landscape screens it shows a persistent module list alongside the
      // routed screen instead of replacing it, so switching modules never
      // requires returning to the timeline. On narrow screens it just
      // returns `child` unchanged - identical to the pre-#40 behavior.
      ShellRoute(
        builder: (context, state, child) =>
            AdaptiveNavigationShell(routerState: state, child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const TimelineScreen(),
          ),
          GoRoute(
            path: '/notes/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title = state.uri.queryParameters['title'] ?? l10n.notes;
              final mode = state.uri.queryParameters['mode'];
              return NotesScreen(
                sessionId: sessionId,
                leaderNoteSessionId:
                    state.uri.queryParameters['leaderSession'],
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/listening-prayer/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title =
                  state.uri.queryParameters['title'] ??
                  l10n.listeningPrayerTitle;
              final mode = state.uri.queryParameters['mode'];
              return ListeningPrayerScreen(
                sessionId: sessionId,
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/goals/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title =
                  state.uri.queryParameters['title'] ?? l10n.goalsTitle;
              final mode = state.uri.queryParameters['mode'];
              return GoalsScreen(
                sessionId: sessionId,
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/gift-reference/:assessmentId',
            builder: (context, state) {
              final assessmentId = state.pathParameters['assessmentId']!;
              return GiftReferenceScreen(assessmentId: assessmentId);
            },
          ),
          GoRoute(
            path: '/spiritual-gifts/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title =
                  state.uri.queryParameters['title'] ??
                  l10n.spiritualGiftsTitle;
              final mode = state.uri.queryParameters['mode'];
              return SpiritualGiftsScreen(
                sessionId: sessionId,
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/values',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final title =
                  state.uri.queryParameters['title'] ?? l10n.valuesTitle;
              final mode = state.uri.queryParameters['mode'];
              return ValuesAssessmentScreen(
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/checklist',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final title =
                  state.uri.queryParameters['title'] ?? l10n.checklistTitle;
              final mode = state.uri.queryParameters['mode'];
              return ChecklistScreen(
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/feedback',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final title =
                  state.uri.queryParameters['title'] ?? l10n.feedbackTitle;
              final mode = state.uri.queryParameters['mode'];
              return FeedbackScreen(
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/imagine/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title =
                  state.uri.queryParameters['title'] ??
                  l10n.timelineImagineTitle;
              final mode = state.uri.queryParameters['mode'];
              return ImagineScreen(
                sessionId: sessionId,
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/life-tree/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title =
                  state.uri.queryParameters['title'] ?? l10n.lifeTreeTitle;
              final mode = state.uri.queryParameters['mode'];
              return LifeTreeScreen(
                sessionId: sessionId,
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/personal-style/:sessionId',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final sessionId = state.pathParameters['sessionId']!;
              final title =
                  state.uri.queryParameters['title'] ?? l10n.personalStyleTitle;
              final mode = state.uri.queryParameters['mode'];
              return PersonalStyleScreen(
                sessionId: sessionId,
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/export',
            builder: (context, state) => const ExportScreen(),
          ),
          GoRoute(
            path: '/leader-materials',
            builder: (context, state) => const LeaderMaterialsScreen(),
          ),
          GoRoute(
            path: '/privacy',
            builder: (context, state) => const PrivacyScreen(),
          ),
          GoRoute(
            path: '/imprint',
            builder: (context, state) =>
                const LegalDocumentScreen(imprint: true),
          ),
          GoRoute(
            path: '/privacy-policy',
            builder: (context, state) =>
                const LegalDocumentScreen(imprint: false),
          ),
          GoRoute(
            path: '/backup',
            builder: (context, state) => const BackupScreen(),
          ),
          GoRoute(
            path: '/group-photo',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final title =
                  state.uri.queryParameters['title'] ?? l10n.session11Title;
              final mode = state.uri.queryParameters['mode'];
              return GroupPhotoScreen(
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
          GoRoute(
            path: '/synthesis',
            builder: (context, state) {
              final l10n = AppLocalizations.of(context);
              final title =
                  state.uri.queryParameters['title'] ??
                  l10n.timelineSynthesisTitle;
              final mode = state.uri.queryParameters['mode'];
              return SynthesisScreen(
                giftsSessionId:
                    state.uri.queryParameters['giftsSession'] ?? 'session_5',
                prayerSessionId:
                    state.uri.queryParameters['prayerSession'] ?? 'session_7',
                goalsSessionId:
                    state.uri.queryParameters['goalsSession'] ?? 'session_10',
                lifeTreeSessionId:
                    state.uri.queryParameters['lifeTreeSession'] ?? 'session_3',
                personalStyleSessionId:
                    state.uri.queryParameters['personalStyleSession'] ??
                    'session_13',
                title: title,
                initialEditMode: mode != 'result',
              );
            },
          ),
        ],
      ),
    ],
  );

  DeepLinkService? _deepLinkService;

  @override
  void initState() {
    super.initState();
    _initDeepLinks();
  }

  Future<void> _initDeepLinks() async {
    final service = DeepLinkService();
    _deepLinkService = service;

    final initialAction = await service.getInitialAction(
      onLanguage: _applyLanguageFromLink,
    );
    if (!mounted) return;
    if (initialAction != null) _handleDeepLinkAction(initialAction);

    service.listen(_handleDeepLinkAction, onLanguage: _applyLanguageFromLink);
  }

  /// `?lang=xx` in a link switches the app language - but only to a
  /// language the app actually supports.
  void _applyLanguageFromLink(String code) {
    final supported = AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == code,
    );
    if (supported && mounted) context.read<LanguageCubit>().select(code);
  }

  void _handleDeepLinkAction(DeepLinkAction action) {
    switch (action) {
      case ShowOnlyModulesAction(
        :final sessionIds,
        :final eventDate,
        :final eventLocation,
      ):
        context.read<TimelineModuleFilterBloc>().add(
          SetAllowedModules(
            sessionIds,
            eventDate: eventDate,
            eventLocation: eventLocation,
          ),
        );
        _router.go('/');
      case GiftReferenceInviteAction(:final assessmentId):
        _router.go('/gift-reference/$assessmentId');
      case GiftReferenceResultAction(
        :final assessmentId,
        :final answersPayload,
        :final label,
      ):
        _importGiftReferenceResult(assessmentId, answersPayload, label);
      case LeaderKeyAction(:final key):
        _handleLeaderKey(key);
    }
  }

  void _handleLeaderKey(String key) {
    context.read<LeaderModeBloc>().add(UnlockLeaderMode(key));
    _router.go('/');

    // Fire after the event above is processed so the shown message matches
    // whether the key actually matched, not the pre-unlock state.
    Future.microtask(() {
      final navigatorContext =
          _router.routerDelegate.navigatorKey.currentContext;
      if (navigatorContext == null || !navigatorContext.mounted) return;
      final isUnlocked = navigatorContext
          .read<LeaderModeBloc>()
          .state
          .isUnlocked;
      ScaffoldMessenger.of(navigatorContext).showSnackBar(
        SnackBar(
          content: Text(
            isUnlocked
                ? AppLocalizations.of(navigatorContext).leaderModeUnlocked
                : AppLocalizations.of(navigatorContext).leaderModeWrongKey,
          ),
        ),
      );
    });
  }

  // Question IDs are stable across locales (see assets/data/gifts_*.json),
  // so which locale we load here doesn't affect decoding correctness - 'de'
  // is always available as GiftsRepository's own fallback anyway.
  Future<void> _importGiftReferenceResult(
    String assessmentId,
    String answersPayload,
    String? label,
  ) async {
    // Only accept results for assessmentIds this device itself invited (#70)
    // - otherwise accidentally opening the wrong one of two reciprocally
    // exchanged links would silently merge unrelated answers into this
    // device's own referenceAnswers.
    if (!context
        .read<SpiritualGiftsBloc>()
        .state
        .issuedReferenceInviteIds
        .contains(assessmentId)) {
      final navigatorContext =
          _router.routerDelegate.navigatorKey.currentContext;
      if (navigatorContext != null && navigatorContext.mounted) {
        ScaffoldMessenger.of(navigatorContext).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(
                navigatorContext,
              ).giftsReferenceImportRejected,
            ),
          ),
        );
      }
      return;
    }

    final gifts = await GiftsRepository().loadGifts('de');
    final questionOrder = SpiritualGiftsState(
      gifts: gifts,
    ).getReferenceQuestionOrder();
    final answers = GiftReferenceLinkService.decodeAnswers(
      answersPayload,
      questionOrder,
    );
    if (!mounted || answers == null) return;

    context.read<SpiritualGiftsBloc>().add(
      SubmitReferenceAssessment(
        assessmentId: assessmentId,
        answers: answers,
        label: label,
      ),
    );
    _router.go('/spiritual-gifts/session_5?mode=result');
  }

  @override
  void dispose() {
    _deepLinkService?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Sprache: erzwungen (Tests) > vom Nutzer / per Link gewählt > Gerät.
    final chosen = context.watch<LanguageCubit>().state;
    final languageCode = widget.forcedLocale ?? chosen;
    return MaterialApp.router(
      title: 'DFL App',
      theme: AppTheme.lightTheme,
      routerConfig: _router,
      locale: languageCode == null ? null : Locale(languageCode),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Beim ersten Start der Datenschutz-Hinweis (nur Kenntnisnahme).
      builder: (context, child) =>
          PrivacyNoticeGate(child: child ?? const SizedBox.shrink()),
    );
  }
}
