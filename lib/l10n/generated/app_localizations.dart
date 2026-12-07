import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('fr'),
    Locale('lt'),
    Locale('pl'),
    Locale('ro'),
    Locale('ru'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'DFL Weekend'**
  String get appTitle;

  /// No description provided for @splitViewSelectModule.
  ///
  /// In en, this message translates to:
  /// **'Select a module on the left to open it here.'**
  String get splitViewSelectModule;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @notesEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No notes yet.'**
  String get notesEmptyState;

  /// No description provided for @entryTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get entryTakePhoto;

  /// No description provided for @entryChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get entryChooseFromGallery;

  /// No description provided for @groupPhotoGuidance.
  ///
  /// In en, this message translates to:
  /// **'Capture your shared moments from the weekend here.'**
  String get groupPhotoGuidance;

  /// No description provided for @groupPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Who\'s in the photo? What made it special?'**
  String get groupPhotoHint;

  /// No description provided for @groupPhotoEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No group photo yet.'**
  String get groupPhotoEmptyState;

  /// No description provided for @notesGuidance.
  ///
  /// In en, this message translates to:
  /// **'Write down what stands out to you from this session.'**
  String get notesGuidance;

  /// No description provided for @photosAndSlides.
  ///
  /// In en, this message translates to:
  /// **'Photos & Slides'**
  String get photosAndSlides;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Type your thoughts here...'**
  String get notesHint;

  /// No description provided for @editMode.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editMode;

  /// No description provided for @resultMode.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultMode;

  /// No description provided for @keyTakeaways.
  ///
  /// In en, this message translates to:
  /// **'Key Takeaways'**
  String get keyTakeaways;

  /// No description provided for @takeawayHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your key takeaway here...'**
  String get takeawayHint;

  /// No description provided for @listeningPrayer.
  ///
  /// In en, this message translates to:
  /// **'Listening Prayer'**
  String get listeningPrayer;

  /// No description provided for @listeningPrayerGuidance.
  ///
  /// In en, this message translates to:
  /// **'Record your impressions during the listening prayer. New fields appear as you write.'**
  String get listeningPrayerGuidance;

  /// No description provided for @impressionHint.
  ///
  /// In en, this message translates to:
  /// **'Write your impression here...'**
  String get impressionHint;

  /// No description provided for @assignedTo.
  ///
  /// In en, this message translates to:
  /// **'For:'**
  String get assignedTo;

  /// No description provided for @receivedImpressions.
  ///
  /// In en, this message translates to:
  /// **'Received Impressions'**
  String get receivedImpressions;

  /// No description provided for @ownImpressions.
  ///
  /// In en, this message translates to:
  /// **'Your Impressions'**
  String get ownImpressions;

  /// No description provided for @threeHighlights.
  ///
  /// In en, this message translates to:
  /// **'3 highlights from listening prayer'**
  String get threeHighlights;

  /// No description provided for @goalsTitle.
  ///
  /// In en, this message translates to:
  /// **'SMART Goals'**
  String get goalsTitle;

  /// No description provided for @goalsGuidance.
  ///
  /// In en, this message translates to:
  /// **'Define exactly 3 goals for your journey. Use the SMART check to ensure they are actionable.'**
  String get goalsGuidance;

  /// No description provided for @goalNumber.
  ///
  /// In en, this message translates to:
  /// **'Goal {number}'**
  String goalNumber(int number);

  /// No description provided for @goalHint.
  ///
  /// In en, this message translates to:
  /// **'What do you want to achieve?'**
  String get goalHint;

  /// No description provided for @smartCheck.
  ///
  /// In en, this message translates to:
  /// **'Check if your goal is SMART:'**
  String get smartCheck;

  /// No description provided for @smartSpecific.
  ///
  /// In en, this message translates to:
  /// **'Specific'**
  String get smartSpecific;

  /// No description provided for @smartSpecificDesc.
  ///
  /// In en, this message translates to:
  /// **'Is the goal precise and clearly defined?'**
  String get smartSpecificDesc;

  /// No description provided for @smartMeasurable.
  ///
  /// In en, this message translates to:
  /// **'Measurable'**
  String get smartMeasurable;

  /// No description provided for @smartMeasurableDesc.
  ///
  /// In en, this message translates to:
  /// **'Are there concrete numbers or criteria to measure success?'**
  String get smartMeasurableDesc;

  /// No description provided for @smartAchievable.
  ///
  /// In en, this message translates to:
  /// **'Achievable'**
  String get smartAchievable;

  /// No description provided for @smartAchievableDesc.
  ///
  /// In en, this message translates to:
  /// **'Is the goal attractive and realistically attainable for you?'**
  String get smartAchievableDesc;

  /// No description provided for @smartRelevant.
  ///
  /// In en, this message translates to:
  /// **'Relevant'**
  String get smartRelevant;

  /// No description provided for @smartRelevantDesc.
  ///
  /// In en, this message translates to:
  /// **'Does this goal truly matter for your overall journey?'**
  String get smartRelevantDesc;

  /// No description provided for @smartTimeBound.
  ///
  /// In en, this message translates to:
  /// **'Time-bound'**
  String get smartTimeBound;

  /// No description provided for @smartTimeBoundDesc.
  ///
  /// In en, this message translates to:
  /// **'Is there a specific deadline or timeframe?'**
  String get smartTimeBoundDesc;

  /// No description provided for @valuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover Values'**
  String get valuesTitle;

  /// No description provided for @valuesPhase1Title.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get valuesPhase1Title;

  /// No description provided for @valuesPhase1Guidance.
  ///
  /// In en, this message translates to:
  /// **'Go through the list and rate each value:\n1 = Very important to me\n2 = Important to me\n3 = Less important to me\n\nGoal: Select exactly 8 values with the rating \'1\'.'**
  String get valuesPhase1Guidance;

  /// No description provided for @valuesSelectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Select exactly 8 values with \"1\". Current: {count} / 8'**
  String valuesSelectionStatus(int count);

  /// No description provided for @valuesSelectionMissing.
  ///
  /// In en, this message translates to:
  /// **'You have currently selected {count} out of 8 values. For optimal results, there should be exactly 8. Do you want to continue anyway?'**
  String valuesSelectionMissing(int count);

  /// No description provided for @valuesPhase2Title.
  ///
  /// In en, this message translates to:
  /// **'Personal Definition'**
  String get valuesPhase2Title;

  /// No description provided for @valuesPhase2Guidance.
  ///
  /// In en, this message translates to:
  /// **'Sort your top-8 values via drag & drop according to their priority for you. Then briefly define what each value means to you personally. The first 3 slots are your absolute key takeaways.'**
  String get valuesPhase2Guidance;

  /// No description provided for @valuesDefinitionLabel.
  ///
  /// In en, this message translates to:
  /// **'My Definition'**
  String get valuesDefinitionLabel;

  /// No description provided for @valuesDefinitionHint.
  ///
  /// In en, this message translates to:
  /// **'What does this value mean to me?'**
  String get valuesDefinitionHint;

  /// No description provided for @valuesPhase3Title.
  ///
  /// In en, this message translates to:
  /// **'Reflection & Future'**
  String get valuesPhase3Title;

  /// No description provided for @valuesPhase3Guidance.
  ///
  /// In en, this message translates to:
  /// **'Take responsibility for your values and look ahead.'**
  String get valuesPhase3Guidance;

  /// No description provided for @valuesReflectionLabel.
  ///
  /// In en, this message translates to:
  /// **'What do you think about your selection? Any surprises?'**
  String get valuesReflectionLabel;

  /// No description provided for @valuesReflectionHint.
  ///
  /// In en, this message translates to:
  /// **'Your thoughts here...'**
  String get valuesReflectionHint;

  /// No description provided for @valuesNextPhaseLabel.
  ///
  /// In en, this message translates to:
  /// **'Describe your next life stage (e.g., new job, retirement):'**
  String get valuesNextPhaseLabel;

  /// No description provided for @valuesNextPhaseHint.
  ///
  /// In en, this message translates to:
  /// **'Future phase...'**
  String get valuesNextPhaseHint;

  /// No description provided for @valuesNextPhaseValuesGuidance.
  ///
  /// In en, this message translates to:
  /// **'Select up to 8 values from the list that will be especially important for this new stage (click in the desired order):'**
  String get valuesNextPhaseValuesGuidance;

  /// No description provided for @valuesResultTitle.
  ///
  /// In en, this message translates to:
  /// **'My Top 8 Values'**
  String get valuesResultTitle;

  /// No description provided for @valuesShareSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'My Most Important Values'**
  String get valuesShareSectionTitle;

  /// No description provided for @lifeTreeTitle.
  ///
  /// In en, this message translates to:
  /// **'My Life Tree'**
  String get lifeTreeTitle;

  /// No description provided for @lifeTreeDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital Life Tree'**
  String get lifeTreeDigital;

  /// No description provided for @lifeTreeAnalog.
  ///
  /// In en, this message translates to:
  /// **'Notes & Drawings'**
  String get lifeTreeAnalog;

  /// No description provided for @lifeTreeStart.
  ///
  /// In en, this message translates to:
  /// **'Start Life Tree (Birth)'**
  String get lifeTreeStart;

  /// No description provided for @lifeTreeBirth.
  ///
  /// In en, this message translates to:
  /// **'Birth'**
  String get lifeTreeBirth;

  /// No description provided for @lifeTreeNodeHint.
  ///
  /// In en, this message translates to:
  /// **'Event...'**
  String get lifeTreeNodeHint;

  /// No description provided for @lifeTreeAddChild.
  ///
  /// In en, this message translates to:
  /// **'+ Child'**
  String get lifeTreeAddChild;

  /// No description provided for @lifeTreeAddSibling.
  ///
  /// In en, this message translates to:
  /// **'+ Sibling'**
  String get lifeTreeAddSibling;

  /// No description provided for @lifeTreeEditNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get lifeTreeEditNote;

  /// No description provided for @lifeTreeShowNotes.
  ///
  /// In en, this message translates to:
  /// **'Show Notes'**
  String get lifeTreeShowNotes;

  /// No description provided for @lifeTreeNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Your thoughts...'**
  String get lifeTreeNoteHint;

  /// No description provided for @lifeTreeSaveNote.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get lifeTreeSaveNote;

  /// No description provided for @lifeTreeDeleteNote.
  ///
  /// In en, this message translates to:
  /// **'Close / Delete'**
  String get lifeTreeDeleteNote;

  /// No description provided for @giftsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading questions...'**
  String get giftsLoading;

  /// No description provided for @giftsQuestionCounter.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String giftsQuestionCounter(int current, int total);

  /// No description provided for @giftsRating0.
  ///
  /// In en, this message translates to:
  /// **'Not at all'**
  String get giftsRating0;

  /// No description provided for @giftsRating1.
  ///
  /// In en, this message translates to:
  /// **'Hardly'**
  String get giftsRating1;

  /// No description provided for @giftsRating2.
  ///
  /// In en, this message translates to:
  /// **'Little'**
  String get giftsRating2;

  /// No description provided for @giftsRating3.
  ///
  /// In en, this message translates to:
  /// **'Partially'**
  String get giftsRating3;

  /// No description provided for @giftsRating4.
  ///
  /// In en, this message translates to:
  /// **'Much'**
  String get giftsRating4;

  /// No description provided for @giftsRating5.
  ///
  /// In en, this message translates to:
  /// **'Very strongly'**
  String get giftsRating5;

  /// No description provided for @giftsRankingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Spiritual Gifts Ranking'**
  String get giftsRankingTitle;

  /// No description provided for @giftsRankingGuidance.
  ///
  /// In en, this message translates to:
  /// **'Tap on a gift to see details and Bible references. Your Top 3 will be automatically included.'**
  String get giftsRankingGuidance;

  /// No description provided for @giftsDormantHeading.
  ///
  /// In en, this message translates to:
  /// **'Dormant Gifts'**
  String get giftsDormantHeading;

  /// No description provided for @giftsDormantGuidance.
  ///
  /// In en, this message translates to:
  /// **'These gifts are also strongly present, but not (yet) among your top 3.'**
  String get giftsDormantGuidance;

  /// No description provided for @giftsOtherHeading.
  ///
  /// In en, this message translates to:
  /// **'Other Gifts'**
  String get giftsOtherHeading;

  /// No description provided for @giftsScorePoints.
  ///
  /// In en, this message translates to:
  /// **'{score} pts.'**
  String giftsScorePoints(int score);

  /// No description provided for @giftsMeaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get giftsMeaning;

  /// No description provided for @giftsDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get giftsDescription;

  /// No description provided for @giftsBibleReferences.
  ///
  /// In en, this message translates to:
  /// **'Bible References'**
  String get giftsBibleReferences;

  /// No description provided for @bibleReferenceOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open \"{reference}\"'**
  String bibleReferenceOpenFailed(String reference);

  /// No description provided for @giftsIncompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Test Incomplete'**
  String get giftsIncompleteTitle;

  /// No description provided for @giftsIncompleteMessage.
  ///
  /// In en, this message translates to:
  /// **'You have only answered {answered} out of {total} questions. Do you really want to finish the test?'**
  String giftsIncompleteMessage(int answered, int total);

  /// No description provided for @giftsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue filling out'**
  String get giftsContinue;

  /// No description provided for @giftsFinishAnyway.
  ///
  /// In en, this message translates to:
  /// **'Finish anyway'**
  String get giftsFinishAnyway;

  /// No description provided for @giftsReferenceInviteButton.
  ///
  /// In en, this message translates to:
  /// **'Invite a reference'**
  String get giftsReferenceInviteButton;

  /// No description provided for @giftsReferenceInviteShareText.
  ///
  /// In en, this message translates to:
  /// **'I\'d love it if you could help assess my Spiritual Gifts: {link}'**
  String giftsReferenceInviteShareText(String link);

  /// No description provided for @giftsReferenceScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Reference Assessment'**
  String get giftsReferenceScreenTitle;

  /// No description provided for @giftsReferenceIntro.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been asked to assess someone for their Spiritual Gifts. Please answer the following questions as honestly as possible - this is about your impression of that person, not about yourself.'**
  String get giftsReferenceIntro;

  /// No description provided for @giftsReferenceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'What should we call you? (optional)'**
  String get giftsReferenceNameLabel;

  /// No description provided for @giftsReferenceNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get giftsReferenceNameHint;

  /// No description provided for @giftsReferenceSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Send result back'**
  String get giftsReferenceSubmitButton;

  /// No description provided for @giftsReferenceShareText.
  ///
  /// In en, this message translates to:
  /// **'Here\'s my feedback: {link}'**
  String giftsReferenceShareText(String link);

  /// No description provided for @giftsReferenceDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you!'**
  String get giftsReferenceDoneTitle;

  /// No description provided for @giftsReferenceDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'Send your result back to the person who invited you using the button below.'**
  String get giftsReferenceDoneMessage;

  /// No description provided for @giftsReferenceCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get giftsReferenceCopyLink;

  /// No description provided for @giftsReferenceLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get giftsReferenceLinkCopied;

  /// No description provided for @giftsReferenceImportRejected.
  ///
  /// In en, this message translates to:
  /// **'This reference link doesn\'t belong to an invite sent from this device, so it wasn\'t imported.'**
  String get giftsReferenceImportRejected;

  /// No description provided for @giftsReferenceInvalidLink.
  ///
  /// In en, this message translates to:
  /// **'This link is invalid or no longer up to date.'**
  String get giftsReferenceInvalidLink;

  /// No description provided for @giftsReferenceLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The questions could not be loaded.'**
  String get giftsReferenceLoadFailed;

  /// No description provided for @giftsReferenceImportedMessage.
  ///
  /// In en, this message translates to:
  /// **'New reference assessment imported!'**
  String get giftsReferenceImportedMessage;

  /// No description provided for @giftsColumnSelf.
  ///
  /// In en, this message translates to:
  /// **'Self'**
  String get giftsColumnSelf;

  /// No description provided for @giftsColumnReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get giftsColumnReference;

  /// No description provided for @giftsColumnTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get giftsColumnTotal;

  /// No description provided for @giftsSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get giftsSortBy;

  /// No description provided for @giftsShareCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Top 3 Gifts (Image)'**
  String get giftsShareCardLabel;

  /// No description provided for @valuesShareCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Top Values (Image)'**
  String get valuesShareCardLabel;

  /// No description provided for @goalsShareCardLabel.
  ///
  /// In en, this message translates to:
  /// **'My Goals (Image)'**
  String get goalsShareCardLabel;

  /// No description provided for @connectionsShareCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Connections (Image)'**
  String get connectionsShareCardLabel;

  /// No description provided for @personalStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Style Profile'**
  String get personalStyleTitle;

  /// No description provided for @personalStyleGuidance.
  ///
  /// In en, this message translates to:
  /// **'For each statement, choose a value between 1 and 6 depending on which of the two statements fits you better.'**
  String get personalStyleGuidance;

  /// No description provided for @personalStyleSectionOrganisation.
  ///
  /// In en, this message translates to:
  /// **'Organisation: Structure vs. Flexibility'**
  String get personalStyleSectionOrganisation;

  /// No description provided for @personalStyleSectionEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy: People vs. Task'**
  String get personalStyleSectionEnergy;

  /// No description provided for @personalStyleQuestionCounter.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total} answered'**
  String personalStyleQuestionCounter(int answered, int total);

  /// No description provided for @personalStyleAxisPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get personalStyleAxisPeople;

  /// No description provided for @personalStyleAxisTask.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get personalStyleAxisTask;

  /// No description provided for @personalStyleAxisStructured.
  ///
  /// In en, this message translates to:
  /// **'Structured'**
  String get personalStyleAxisStructured;

  /// No description provided for @personalStyleAxisUnstructured.
  ///
  /// In en, this message translates to:
  /// **'Unstructured'**
  String get personalStyleAxisUnstructured;

  /// No description provided for @personalStyleResultHeading.
  ///
  /// In en, this message translates to:
  /// **'Your Profile'**
  String get personalStyleResultHeading;

  /// No description provided for @personalStyleIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Answer all questions in edit mode first to see your profile.'**
  String get personalStyleIncomplete;

  /// No description provided for @personalStyleShareCardLabel.
  ///
  /// In en, this message translates to:
  /// **'My Profile (Image)'**
  String get personalStyleShareCardLabel;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Final Export'**
  String get exportTitle;

  /// No description provided for @leaderInfoButton.
  ///
  /// In en, this message translates to:
  /// **'Leader info'**
  String get leaderInfoButton;

  /// No description provided for @leaderInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Leader info'**
  String get leaderInfoTitle;

  /// No description provided for @leaderModeUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Leader mode enabled.'**
  String get leaderModeUnlocked;

  /// No description provided for @leaderModeWrongKey.
  ///
  /// In en, this message translates to:
  /// **'This link doesn\'t contain a valid leader key.'**
  String get leaderModeWrongKey;

  /// No description provided for @leaderModeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Leader Mode'**
  String get leaderModeSectionTitle;

  /// No description provided for @leaderModeSectionGuidance.
  ///
  /// In en, this message translates to:
  /// **'Leader mode is active on this device - modules show an extra leader-info button with the speaker notes. Turn it off before handing this device to a participant.'**
  String get leaderModeSectionGuidance;

  /// No description provided for @leaderModeLockButton.
  ///
  /// In en, this message translates to:
  /// **'Turn off leader mode'**
  String get leaderModeLockButton;

  /// No description provided for @checklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get checklistTitle;

  /// No description provided for @checklistGuidance.
  ///
  /// In en, this message translates to:
  /// **'Check off what you\'ve already packed or taken care of. Add your own items below.'**
  String get checklistGuidance;

  /// No description provided for @checklistItemPersonalItems.
  ///
  /// In en, this message translates to:
  /// **'Personal items'**
  String get checklistItemPersonalItems;

  /// No description provided for @checklistItemBible.
  ///
  /// In en, this message translates to:
  /// **'Bible'**
  String get checklistItemBible;

  /// No description provided for @checklistItemWritingUtensils.
  ///
  /// In en, this message translates to:
  /// **'Writing utensils'**
  String get checklistItemWritingUtensils;

  /// No description provided for @checklistItemCasualClothes.
  ///
  /// In en, this message translates to:
  /// **'Casual clothes'**
  String get checklistItemCasualClothes;

  /// No description provided for @checklistItemGiftsValuesTest.
  ///
  /// In en, this message translates to:
  /// **'Completed spiritual gifts / values assessment'**
  String get checklistItemGiftsValuesTest;

  /// No description provided for @checklistAddItemHint.
  ///
  /// In en, this message translates to:
  /// **'Add your own item'**
  String get checklistAddItemHint;

  /// No description provided for @checklistAddItemButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get checklistAddItemButton;

  /// No description provided for @checklistRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get checklistRemoveItem;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupTitle;

  /// No description provided for @backupGuidance.
  ///
  /// In en, this message translates to:
  /// **'All your entries are stored only on this device. Create a backup regularly so nothing is lost if you reinstall the app, switch devices, or browser data gets cleared.'**
  String get backupGuidance;

  /// No description provided for @backupExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupExportTitle;

  /// No description provided for @backupExportGuidance.
  ///
  /// In en, this message translates to:
  /// **'Saves all your entries from every module into a file you can, for example, email to yourself or store in the cloud.'**
  String get backupExportGuidance;

  /// No description provided for @backupExportButton.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get backupExportButton;

  /// No description provided for @backupExportError.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be created.'**
  String get backupExportError;

  /// No description provided for @backupImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get backupImportTitle;

  /// No description provided for @backupImportGuidance.
  ///
  /// In en, this message translates to:
  /// **'Restores your entries from a previously exported backup file. Existing entries on this device will be overwritten.'**
  String get backupImportGuidance;

  /// No description provided for @backupImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get backupImportButton;

  /// No description provided for @backupImportConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup?'**
  String get backupImportConfirmTitle;

  /// No description provided for @backupImportConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'All current entries on this device will be replaced with the data from the backup file. This cannot be undone.'**
  String get backupImportConfirmMessage;

  /// No description provided for @backupImportConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Overwrite and restore'**
  String get backupImportConfirmAction;

  /// No description provided for @backupImportInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'This file isn\'t a valid DFL backup.'**
  String get backupImportInvalidFile;

  /// No description provided for @backupImportError.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be restored.'**
  String get backupImportError;

  /// No description provided for @exportSelectionGuidance.
  ///
  /// In en, this message translates to:
  /// **'Choose which areas to include in your personal final document.'**
  String get exportSelectionGuidance;

  /// No description provided for @exportGenerateButton.
  ///
  /// In en, this message translates to:
  /// **'Create & share PDF'**
  String get exportGenerateButton;

  /// No description provided for @exportEmptyState.
  ///
  /// In en, this message translates to:
  /// **'No content to export yet. Fill in a few modules first.'**
  String get exportEmptyState;

  /// No description provided for @exportError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while creating the PDF. Please try again.'**
  String get exportError;

  /// No description provided for @exportGenerating.
  ///
  /// In en, this message translates to:
  /// **'Creating PDF …'**
  String get exportGenerating;

  /// No description provided for @lifeTreeShareGraph.
  ///
  /// In en, this message translates to:
  /// **'Digital Life Tree (Graph)'**
  String get lifeTreeShareGraph;

  /// No description provided for @lifeTreeFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen Mode'**
  String get lifeTreeFullscreen;

  /// No description provided for @lifeTreeExitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit Fullscreen'**
  String get lifeTreeExitFullscreen;

  /// No description provided for @lifeTreeShareEvent.
  ///
  /// In en, this message translates to:
  /// **'Event: {text}'**
  String lifeTreeShareEvent(String text);

  /// No description provided for @lifeTreeShareNote.
  ///
  /// In en, this message translates to:
  /// **'Note: {text}'**
  String lifeTreeShareNote(String text);

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want to share?'**
  String get shareTitle;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @shareSubject.
  ///
  /// In en, this message translates to:
  /// **'My results from DFL Weekend'**
  String get shareSubject;

  /// No description provided for @shareFooter.
  ///
  /// In en, this message translates to:
  /// **'Created during the DFL Weekend'**
  String get shareFooter;

  /// No description provided for @shareKeyTakeaways.
  ///
  /// In en, this message translates to:
  /// **'Key Takeaways:'**
  String get shareKeyTakeaways;

  /// No description provided for @shareDetailsAndNotes.
  ///
  /// In en, this message translates to:
  /// **'Details & Notes:'**
  String get shareDetailsAndNotes;

  /// No description provided for @shareIntro.
  ///
  /// In en, this message translates to:
  /// **'Check out my results:'**
  String get shareIntro;

  /// No description provided for @spiritualGiftsTitle.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Gifts'**
  String get spiritualGiftsTitle;

  /// No description provided for @listeningPrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening Prayer'**
  String get listeningPrayerTitle;

  /// No description provided for @shareGoalItem.
  ///
  /// In en, this message translates to:
  /// **'Goal {index}'**
  String shareGoalItem(int index);

  /// No description provided for @shareNoteItem.
  ///
  /// In en, this message translates to:
  /// **'Note {index}'**
  String shareNoteItem(int index);

  /// No description provided for @shareInsightItem.
  ///
  /// In en, this message translates to:
  /// **'Insight {index}'**
  String shareInsightItem(int index);

  /// No description provided for @shareNoteOrDrawing.
  ///
  /// In en, this message translates to:
  /// **'Note / Drawing'**
  String get shareNoteOrDrawing;

  /// No description provided for @shareGiftItem.
  ///
  /// In en, this message translates to:
  /// **'Gift {index}: {name}'**
  String shareGiftItem(int index, String name);

  /// No description provided for @shareHighlightItem.
  ///
  /// In en, this message translates to:
  /// **'Highlight {index}'**
  String shareHighlightItem(int index);

  /// No description provided for @shareImpressionItem.
  ///
  /// In en, this message translates to:
  /// **'Impression {index}'**
  String shareImpressionItem(int index);

  /// No description provided for @connectionsSummaryItem.
  ///
  /// In en, this message translates to:
  /// **'Connection {index}'**
  String connectionsSummaryItem(int index);

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Feedback Form'**
  String get feedbackTitle;

  /// No description provided for @feedbackGuidance.
  ///
  /// In en, this message translates to:
  /// **'Please give us your feedback on the seminar so that we can make it even better next time.'**
  String get feedbackGuidance;

  /// No description provided for @feedbackCsvColumnCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get feedbackCsvColumnCategory;

  /// No description provided for @feedbackCsvColumnQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get feedbackCsvColumnQuestion;

  /// No description provided for @feedbackCsvColumnAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get feedbackCsvColumnAnswer;

  /// No description provided for @feedbackLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating: {rating}'**
  String feedbackLabel(int rating);

  /// No description provided for @session1Title.
  ///
  /// In en, this message translates to:
  /// **'Session One: Hello, Good Evening and Welcome'**
  String get session1Title;

  /// No description provided for @session1Desc.
  ///
  /// In en, this message translates to:
  /// **'Welcome and introduction to the DFL weekend.'**
  String get session1Desc;

  /// No description provided for @session2Title.
  ///
  /// In en, this message translates to:
  /// **'Session Two: Back to the Future'**
  String get session2Title;

  /// No description provided for @session2Desc.
  ///
  /// In en, this message translates to:
  /// **'Reflection on one\'s own history.'**
  String get session2Desc;

  /// No description provided for @session3Title.
  ///
  /// In en, this message translates to:
  /// **'Life Tree – create your personal life tree'**
  String get session3Title;

  /// No description provided for @session3Desc.
  ///
  /// In en, this message translates to:
  /// **'Creating your personal life tree in a group setting.'**
  String get session3Desc;

  /// No description provided for @session4Title.
  ///
  /// In en, this message translates to:
  /// **'Session Three: The Here and Now'**
  String get session4Title;

  /// No description provided for @session4Desc.
  ///
  /// In en, this message translates to:
  /// **'Present and Identity.'**
  String get session4Desc;

  /// No description provided for @session5Title.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Gifts'**
  String get session5Title;

  /// No description provided for @session5Desc.
  ///
  /// In en, this message translates to:
  /// **'Discovery and classification of spiritual gifts.'**
  String get session5Desc;

  /// No description provided for @session6Title.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get session6Title;

  /// No description provided for @session6Desc.
  ///
  /// In en, this message translates to:
  /// **'Find your eight most important values and describe what they mean to you.'**
  String get session6Desc;

  /// No description provided for @session7Title.
  ///
  /// In en, this message translates to:
  /// **'Session Four: Pray, Dream, Listen!'**
  String get session7Title;

  /// No description provided for @session7Desc.
  ///
  /// In en, this message translates to:
  /// **'Practical introduction and time for listening prayer.'**
  String get session7Desc;

  /// No description provided for @session8Title.
  ///
  /// In en, this message translates to:
  /// **'Developing a Vision for the Future'**
  String get session8Title;

  /// No description provided for @session8Desc.
  ///
  /// In en, this message translates to:
  /// **'The Big Picture I (Collage) from life tree, gifts, values, and listening prayer.'**
  String get session8Desc;

  /// No description provided for @session9Title.
  ///
  /// In en, this message translates to:
  /// **'Session Five: Do you know the way to San Jose'**
  String get session9Title;

  /// No description provided for @session9Desc.
  ///
  /// In en, this message translates to:
  /// **'Outlook and next steps.'**
  String get session9Desc;

  /// No description provided for @session10Title.
  ///
  /// In en, this message translates to:
  /// **'Setting 3 Goals'**
  String get session10Title;

  /// No description provided for @session10Desc.
  ///
  /// In en, this message translates to:
  /// **'Personal goal setting in individual sessions.'**
  String get session10Desc;

  /// No description provided for @session11Title.
  ///
  /// In en, this message translates to:
  /// **'Group Photo'**
  String get session11Title;

  /// No description provided for @timelineSynthesisTitle.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get timelineSynthesisTitle;

  /// No description provided for @timelineSynthesisDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover connections'**
  String get timelineSynthesisDesc;

  /// No description provided for @timelineImagineTitle.
  ///
  /// In en, this message translates to:
  /// **'Imagine'**
  String get timelineImagineTitle;

  /// No description provided for @timelineImagineDesc.
  ///
  /// In en, this message translates to:
  /// **'Shape future images and capture your thoughts for the next life phase.'**
  String get timelineImagineDesc;

  /// No description provided for @timelineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the timeline. Please restart the app.'**
  String get timelineUnavailable;

  /// No description provided for @session12Title.
  ///
  /// In en, this message translates to:
  /// **'Feedback Form'**
  String get session12Title;

  /// No description provided for @session13Title.
  ///
  /// In en, this message translates to:
  /// **'Personal Style Profile'**
  String get session13Title;

  /// No description provided for @session13Desc.
  ///
  /// In en, this message translates to:
  /// **'Discover your preferred working and interaction style.'**
  String get session13Desc;

  /// No description provided for @session14Title.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get session14Title;

  /// No description provided for @session14Desc.
  ///
  /// In en, this message translates to:
  /// **'What to bring and how to prepare.'**
  String get session14Desc;

  /// No description provided for @valueGenauigkeit.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get valueGenauigkeit;

  /// No description provided for @valueFamilie.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get valueFamilie;

  /// No description provided for @valuePersEntwicklung.
  ///
  /// In en, this message translates to:
  /// **'Personal Development'**
  String get valuePersEntwicklung;

  /// No description provided for @valueAusfuehrung.
  ///
  /// In en, this message translates to:
  /// **'Execution'**
  String get valueAusfuehrung;

  /// No description provided for @valueFinanzielleSicherheit.
  ///
  /// In en, this message translates to:
  /// **'Financial Security'**
  String get valueFinanzielleSicherheit;

  /// No description provided for @valueBeitragMitarbeit.
  ///
  /// In en, this message translates to:
  /// **'Contribution'**
  String get valueBeitragMitarbeit;

  /// No description provided for @valueAufstieg.
  ///
  /// In en, this message translates to:
  /// **'Advancement'**
  String get valueAufstieg;

  /// No description provided for @valueFlexibilitaet.
  ///
  /// In en, this message translates to:
  /// **'Flexibility'**
  String get valueFlexibilitaet;

  /// No description provided for @valueLeistungEnergie.
  ///
  /// In en, this message translates to:
  /// **'Achievement (Energy)'**
  String get valueLeistungEnergie;

  /// No description provided for @valueAbenteuer.
  ///
  /// In en, this message translates to:
  /// **'Adventure'**
  String get valueAbenteuer;

  /// No description provided for @valueFreundschaft.
  ///
  /// In en, this message translates to:
  /// **'Friendship'**
  String get valueFreundschaft;

  /// No description provided for @valuePrestige.
  ///
  /// In en, this message translates to:
  /// **'Prestige'**
  String get valuePrestige;

  /// No description provided for @valueAesthetik.
  ///
  /// In en, this message translates to:
  /// **'Aesthetics'**
  String get valueAesthetik;

  /// No description provided for @valueGrosszuegigkeit.
  ///
  /// In en, this message translates to:
  /// **'Generosity'**
  String get valueGrosszuegigkeit;

  /// No description provided for @valueAnerkennung.
  ///
  /// In en, this message translates to:
  /// **'Recognition'**
  String get valueAnerkennung;

  /// No description provided for @valueKuenstlerischerAusdruck.
  ///
  /// In en, this message translates to:
  /// **'Artistic Expression'**
  String get valueKuenstlerischerAusdruck;

  /// No description provided for @valueGlueck.
  ///
  /// In en, this message translates to:
  /// **'Happiness'**
  String get valueGlueck;

  /// No description provided for @valuePersGlaube.
  ///
  /// In en, this message translates to:
  /// **'Personal Faith'**
  String get valuePersGlaube;

  /// No description provided for @valueEchtheit.
  ///
  /// In en, this message translates to:
  /// **'Authenticity'**
  String get valueEchtheit;

  /// No description provided for @valueHumor.
  ///
  /// In en, this message translates to:
  /// **'Humor'**
  String get valueHumor;

  /// No description provided for @valueVerantwortung.
  ///
  /// In en, this message translates to:
  /// **'Responsibility'**
  String get valueVerantwortung;

  /// No description provided for @valueGleichgewicht.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get valueGleichgewicht;

  /// No description provided for @valueUnabhaengigkeit.
  ///
  /// In en, this message translates to:
  /// **'Independence'**
  String get valueUnabhaengigkeit;

  /// No description provided for @valueSicherheit.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get valueSicherheit;

  /// No description provided for @valueHerausforderung.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get valueHerausforderung;

  /// No description provided for @valueIntegritaet.
  ///
  /// In en, this message translates to:
  /// **'Integrity'**
  String get valueIntegritaet;

  /// No description provided for @valueSelbstachtung.
  ///
  /// In en, this message translates to:
  /// **'Self-respect'**
  String get valueSelbstachtung;

  /// No description provided for @valueBefaehigung.
  ///
  /// In en, this message translates to:
  /// **'Empowerment'**
  String get valueBefaehigung;

  /// No description provided for @valueLernen.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get valueLernen;

  /// No description provided for @valueDienst.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get valueDienst;

  /// No description provided for @valueWettbewerb.
  ///
  /// In en, this message translates to:
  /// **'Competition'**
  String get valueWettbewerb;

  /// No description provided for @valueFreizeit.
  ///
  /// In en, this message translates to:
  /// **'Leisure'**
  String get valueFreizeit;

  /// No description provided for @valueBestaendigkeit.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get valueBestaendigkeit;

  /// No description provided for @valueAnpassung.
  ///
  /// In en, this message translates to:
  /// **'Adaptation'**
  String get valueAnpassung;

  /// No description provided for @valueWohnort.
  ///
  /// In en, this message translates to:
  /// **'Residence'**
  String get valueWohnort;

  /// No description provided for @valueToleranz.
  ///
  /// In en, this message translates to:
  /// **'Tolerance'**
  String get valueToleranz;

  /// No description provided for @valueKoerperlicheFitnessGesundheit.
  ///
  /// In en, this message translates to:
  /// **'Physical Fitness & Health'**
  String get valueKoerperlicheFitnessGesundheit;

  /// No description provided for @valueLiebe.
  ///
  /// In en, this message translates to:
  /// **'Love'**
  String get valueLiebe;

  /// No description provided for @valueTradition.
  ///
  /// In en, this message translates to:
  /// **'Tradition'**
  String get valueTradition;

  /// No description provided for @valueKontrolle.
  ///
  /// In en, this message translates to:
  /// **'Control'**
  String get valueKontrolle;

  /// No description provided for @valueAusdauerBeharrlichkeit.
  ///
  /// In en, this message translates to:
  /// **'Endurance - Perseverance'**
  String get valueAusdauerBeharrlichkeit;

  /// No description provided for @valueVielfaeltigkeit.
  ///
  /// In en, this message translates to:
  /// **'Diversity'**
  String get valueVielfaeltigkeit;

  /// No description provided for @valueKooperation.
  ///
  /// In en, this message translates to:
  /// **'Cooperation'**
  String get valueKooperation;

  /// No description provided for @valueNatur.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get valueNatur;

  /// No description provided for @valueEinfluss.
  ///
  /// In en, this message translates to:
  /// **'Influence'**
  String get valueEinfluss;

  /// No description provided for @valueKreativitaet.
  ///
  /// In en, this message translates to:
  /// **'Creativity'**
  String get valueKreativitaet;

  /// No description provided for @valueOrganisation.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get valueOrganisation;

  /// No description provided for @valueEffektivitaet.
  ///
  /// In en, this message translates to:
  /// **'Effectiveness'**
  String get valueEffektivitaet;

  /// No description provided for @valueFriede.
  ///
  /// In en, this message translates to:
  /// **'Peace'**
  String get valueFriede;

  /// No description provided for @valueFairness.
  ///
  /// In en, this message translates to:
  /// **'Fairness'**
  String get valueFairness;

  /// No description provided for @valueLoyalitaet.
  ///
  /// In en, this message translates to:
  /// **'Loyalty'**
  String get valueLoyalitaet;

  /// No description provided for @valuesNoValuesSelected.
  ///
  /// In en, this message translates to:
  /// **'No values selected yet.'**
  String get valuesNoValuesSelected;

  /// No description provided for @valuesSelectEightFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select 8 values in Phase 1 (Rating) first.'**
  String get valuesSelectEightFirst;

  /// No description provided for @connectionsColLifeTree.
  ///
  /// In en, this message translates to:
  /// **'Life Tree'**
  String get connectionsColLifeTree;

  /// No description provided for @connectionsColValues.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get connectionsColValues;

  /// No description provided for @connectionsColGifts.
  ///
  /// In en, this message translates to:
  /// **'Gifts'**
  String get connectionsColGifts;

  /// No description provided for @connectionsColPrayer.
  ///
  /// In en, this message translates to:
  /// **'Listening Prayer'**
  String get connectionsColPrayer;

  /// No description provided for @connectionsColGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get connectionsColGoals;

  /// No description provided for @connectionsColPersonalStyle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get connectionsColPersonalStyle;

  /// No description provided for @connectionsGroupedByColor.
  ///
  /// In en, this message translates to:
  /// **'Grouped by Color'**
  String get connectionsGroupedByColor;

  /// No description provided for @connectionsMatrixView.
  ///
  /// In en, this message translates to:
  /// **'Matrix View'**
  String get connectionsMatrixView;

  /// No description provided for @connectionsColorGroup.
  ///
  /// In en, this message translates to:
  /// **'Color Group ({count})'**
  String connectionsColorGroup(int count);

  /// No description provided for @connectionsNoContent.
  ///
  /// In en, this message translates to:
  /// **'No key takeaways yet. Please edit at least one module (Life Tree, Values, Gifts, or Listening Prayer) first.'**
  String get connectionsNoContent;

  /// No description provided for @connectionsGuidance.
  ///
  /// In en, this message translates to:
  /// **'Sort cards within a column by drag & drop. Assign each card a color to mark commonalities.'**
  String get connectionsGuidance;

  /// No description provided for @connectionsAssignColor.
  ///
  /// In en, this message translates to:
  /// **'Assign Color'**
  String get connectionsAssignColor;

  /// No description provided for @connectionsColorNone.
  ///
  /// In en, this message translates to:
  /// **'No Color'**
  String get connectionsColorNone;

  /// No description provided for @connectionsColorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get connectionsColorRed;

  /// No description provided for @connectionsColorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get connectionsColorBlue;

  /// No description provided for @connectionsColorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get connectionsColorGreen;

  /// No description provided for @connectionsColorGold.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get connectionsColorGold;

  /// No description provided for @imagineLabelPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get imagineLabelPast;

  /// No description provided for @imagineLabelFuture.
  ///
  /// In en, this message translates to:
  /// **'Future'**
  String get imagineLabelFuture;

  /// No description provided for @imagineSubtitlePast.
  ///
  /// In en, this message translates to:
  /// **'Choose an image for your past'**
  String get imagineSubtitlePast;

  /// No description provided for @imagineSubtitleFuture.
  ///
  /// In en, this message translates to:
  /// **'Choose an image for your future'**
  String get imagineSubtitleFuture;

  /// No description provided for @imagineNoImagesSelected.
  ///
  /// In en, this message translates to:
  /// **'No images selected yet.'**
  String get imagineNoImagesSelected;

  /// No description provided for @imagineLabelCombined.
  ///
  /// In en, this message translates to:
  /// **'Past + Future (one image)'**
  String get imagineLabelCombined;

  /// No description provided for @leaderMaterialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Leader materials'**
  String get leaderMaterialsTitle;

  /// No description provided for @leaderBookletTitle.
  ///
  /// In en, this message translates to:
  /// **'Leader booklet as PDF'**
  String get leaderBookletTitle;

  /// No description provided for @leaderBookletDescription.
  ///
  /// In en, this message translates to:
  /// **'All leader info (checklist, team training and all sessions) as a PDF to save, print or share.'**
  String get leaderBookletDescription;

  /// No description provided for @leaderBookletError.
  ///
  /// In en, this message translates to:
  /// **'The PDF could not be created.'**
  String get leaderBookletError;

  /// No description provided for @leaderTemplatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get leaderTemplatesTitle;

  /// No description provided for @leaderTemplateSchedulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedules: listening prayer & conversations'**
  String get leaderTemplateSchedulesTitle;

  /// No description provided for @leaderTemplateSchedulesDescription.
  ///
  /// In en, this message translates to:
  /// **'Blank schedules to print (PDF).'**
  String get leaderTemplateSchedulesDescription;

  /// No description provided for @leaderTemplateCertificateTitle.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get leaderTemplateCertificateTitle;

  /// No description provided for @leaderTemplateCertificateDescription.
  ///
  /// In en, this message translates to:
  /// **'Certificate of participation as a PDF – with names entered here or to fill in by hand.'**
  String get leaderTemplateCertificateDescription;

  /// No description provided for @leaderTemplateError.
  ///
  /// In en, this message translates to:
  /// **'The template could not be opened.'**
  String get leaderTemplateError;

  /// No description provided for @leaderDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get leaderDownload;

  /// No description provided for @certificateTitle.
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get certificateTitle;

  /// No description provided for @certificateParticipated.
  ///
  /// In en, this message translates to:
  /// **'has successfully taken part in the course'**
  String get certificateParticipated;

  /// No description provided for @certificateCourse.
  ///
  /// In en, this message translates to:
  /// **'Design for Life – Discover God\'s plan for your life'**
  String get certificateCourse;

  /// No description provided for @certificateDescription.
  ///
  /// In en, this message translates to:
  /// **'Through reflection on life events, gifts and values, possible directions for the personal path of life with God were worked out in prayer.'**
  String get certificateDescription;

  /// No description provided for @certificateVerse.
  ///
  /// In en, this message translates to:
  /// **'For we are God\'s masterpiece. He has created us anew in Christ Jesus, so we can do the good things he planned for us long ago.'**
  String get certificateVerse;

  /// No description provided for @certificateVerseRef.
  ///
  /// In en, this message translates to:
  /// **'Ephesians 2:10'**
  String get certificateVerseRef;

  /// No description provided for @certificateSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get certificateSignature;

  /// No description provided for @certificatePlaceDate.
  ///
  /// In en, this message translates to:
  /// **'Place, date'**
  String get certificatePlaceDate;

  /// No description provided for @scheduleTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get scheduleTime;

  /// No description provided for @scheduleWho.
  ///
  /// In en, this message translates to:
  /// **'Who'**
  String get scheduleWho;

  /// No description provided for @scheduleConversationLeader.
  ///
  /// In en, this message translates to:
  /// **'Conversation leader'**
  String get scheduleConversationLeader;

  /// No description provided for @scheduleListeningPrayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening prayer'**
  String get scheduleListeningPrayerTitle;

  /// No description provided for @scheduleConversationTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal conversation'**
  String get scheduleConversationTitle;

  /// No description provided for @leaderCertificateNames.
  ///
  /// In en, this message translates to:
  /// **'Names (one per line)'**
  String get leaderCertificateNames;

  /// No description provided for @leaderCertificateNamesHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to write the name by hand.'**
  String get leaderCertificateNamesHint;

  /// No description provided for @leaderCertificatePlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get leaderCertificatePlace;

  /// No description provided for @leaderCertificateDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get leaderCertificateDate;

  /// No description provided for @leaderCertificateCreate.
  ///
  /// In en, this message translates to:
  /// **'Create certificates'**
  String get leaderCertificateCreate;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (device language)'**
  String get languageAuto;

  /// No description provided for @languageDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft – machine translated'**
  String get languageDraft;

  /// No description provided for @leaderChecklistAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add your own item'**
  String get leaderChecklistAddItem;

  /// No description provided for @leaderChecklistNewItemHint.
  ///
  /// In en, this message translates to:
  /// **'Your own item …'**
  String get leaderChecklistNewItemHint;

  /// No description provided for @leaderChecklistRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get leaderChecklistRemoveItem;

  /// No description provided for @leaderPersonalNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'My notes'**
  String get leaderPersonalNotesTitle;

  /// No description provided for @leaderPersonalNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Your own notes on this session (stored only on this device) …'**
  String get leaderPersonalNotesHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'fr',
    'lt',
    'pl',
    'ro',
    'ru',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'lt':
      return AppLocalizationsLt();
    case 'pl':
      return AppLocalizationsPl();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
