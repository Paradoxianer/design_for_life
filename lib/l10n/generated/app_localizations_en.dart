// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DFL Weekend';

  @override
  String get splitViewSelectModule =>
      'Select a module on the left to open it here.';

  @override
  String get notes => 'Notes';

  @override
  String get notesEmptyState => 'No notes yet.';

  @override
  String get entryTakePhoto => 'Take photo';

  @override
  String get entryChooseFromGallery => 'Choose from gallery';

  @override
  String get groupPhotoGuidance =>
      'Capture your shared moments from the weekend here.';

  @override
  String get groupPhotoHint => 'Who\'s in the photo? What made it special?';

  @override
  String get groupPhotoEmptyState => 'No group photo yet.';

  @override
  String get notesGuidance =>
      'Write down what stands out to you from this session.';

  @override
  String get photosAndSlides => 'Photos & Slides';

  @override
  String get notesHint => 'Type your thoughts here...';

  @override
  String get editMode => 'Edit';

  @override
  String get resultMode => 'Result';

  @override
  String get keyTakeaways => 'Key Takeaways';

  @override
  String get takeawayHint => 'Enter your key takeaway here...';

  @override
  String get listeningPrayer => 'Listening Prayer';

  @override
  String get listeningPrayerGuidance =>
      'Record your impressions during the listening prayer. New fields appear as you write.';

  @override
  String get impressionHint => 'Write your impression here...';

  @override
  String get assignedTo => 'For:';

  @override
  String get receivedImpressions => 'Received Impressions';

  @override
  String get ownImpressions => 'Your Impressions';

  @override
  String get threeHighlights => '3 highlights from listening prayer';

  @override
  String get goalsTitle => 'SMART Goals';

  @override
  String get goalsGuidance =>
      'Define exactly 3 goals for your journey. Use the SMART check to ensure they are actionable.';

  @override
  String goalNumber(int number) {
    return 'Goal $number';
  }

  @override
  String get goalHint => 'What do you want to achieve?';

  @override
  String get smartCheck => 'Check if your goal is SMART:';

  @override
  String get smartSpecific => 'Specific';

  @override
  String get smartSpecificDesc => 'Is the goal precise and clearly defined?';

  @override
  String get smartMeasurable => 'Measurable';

  @override
  String get smartMeasurableDesc =>
      'Are there concrete numbers or criteria to measure success?';

  @override
  String get smartAchievable => 'Achievable';

  @override
  String get smartAchievableDesc =>
      'Is the goal attractive and realistically attainable for you?';

  @override
  String get smartRelevant => 'Relevant';

  @override
  String get smartRelevantDesc =>
      'Does this goal truly matter for your overall journey?';

  @override
  String get smartTimeBound => 'Time-bound';

  @override
  String get smartTimeBoundDesc => 'Is there a specific deadline or timeframe?';

  @override
  String get valuesTitle => 'Discover Values';

  @override
  String get valuesPhase1Title => 'Rating';

  @override
  String get valuesPhase1Guidance =>
      'Go through the list and rate each value:\n1 = Very important to me\n2 = Important to me\n3 = Less important to me\n\nGoal: Select exactly 8 values with the rating \'1\'.';

  @override
  String valuesSelectionStatus(int count) {
    return 'Select exactly 8 values with \"1\". Current: $count / 8';
  }

  @override
  String valuesSelectionMissing(int count) {
    return 'You have currently selected $count out of 8 values. For optimal results, there should be exactly 8. Do you want to continue anyway?';
  }

  @override
  String get valuesPhase2Title => 'Personal Definition';

  @override
  String get valuesPhase2Guidance =>
      'Sort your top-8 values via drag & drop according to their priority for you. Then briefly define what each value means to you personally. The first 3 slots are your absolute key takeaways.';

  @override
  String get valuesDefinitionLabel => 'My Definition';

  @override
  String get valuesDefinitionHint => 'What does this value mean to me?';

  @override
  String get valuesPhase3Title => 'Reflection & Future';

  @override
  String get valuesPhase3Guidance =>
      'Take responsibility for your values and look ahead.';

  @override
  String get valuesReflectionLabel =>
      'What do you think about your selection? Any surprises?';

  @override
  String get valuesReflectionHint => 'Your thoughts here...';

  @override
  String get valuesNextPhaseLabel =>
      'Describe your next life stage (e.g., new job, retirement):';

  @override
  String get valuesNextPhaseHint => 'Future phase...';

  @override
  String get valuesNextPhaseValuesGuidance =>
      'Select up to 8 values from the list that will be especially important for this new stage (click in the desired order):';

  @override
  String get valuesResultTitle => 'My Top 8 Values';

  @override
  String get valuesShareSectionTitle => 'My Most Important Values';

  @override
  String get lifeTreeTitle => 'My Life Tree';

  @override
  String get lifeTreeDigital => 'Digital Life Tree';

  @override
  String get lifeTreeAnalog => 'Notes & Drawings';

  @override
  String get lifeTreeStart => 'Start Life Tree (Birth)';

  @override
  String get lifeTreeBirth => 'Birth';

  @override
  String get lifeTreeNodeHint => 'Event...';

  @override
  String get lifeTreeAddChild => '+ Child';

  @override
  String get lifeTreeAddSibling => '+ Sibling';

  @override
  String get lifeTreeEditNote => 'Edit Note';

  @override
  String get lifeTreeShowNotes => 'Show Notes';

  @override
  String get lifeTreeNoteHint => 'Your thoughts...';

  @override
  String get lifeTreeSaveNote => 'Save';

  @override
  String get lifeTreeDeleteNote => 'Close / Delete';

  @override
  String get giftsLoading => 'Loading questions...';

  @override
  String giftsQuestionCounter(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get giftsRating0 => 'Not at all';

  @override
  String get giftsRating1 => 'Hardly';

  @override
  String get giftsRating2 => 'Little';

  @override
  String get giftsRating3 => 'Partially';

  @override
  String get giftsRating4 => 'Much';

  @override
  String get giftsRating5 => 'Very strongly';

  @override
  String get giftsRankingTitle => 'Your Spiritual Gifts Ranking';

  @override
  String get giftsRankingGuidance =>
      'Tap on a gift to see details and Bible references. Your Top 3 will be automatically included.';

  @override
  String get giftsDormantHeading => 'Dormant Gifts';

  @override
  String get giftsDormantGuidance =>
      'These gifts are also strongly present, but not (yet) among your top 3.';

  @override
  String get giftsOtherHeading => 'Other Gifts';

  @override
  String giftsScorePoints(int score) {
    return '$score pts.';
  }

  @override
  String get giftsMeaning => 'Meaning';

  @override
  String get giftsDescription => 'Description';

  @override
  String get giftsBibleReferences => 'Bible References';

  @override
  String bibleReferenceOpenFailed(String reference) {
    return 'Could not open \"$reference\"';
  }

  @override
  String get giftsIncompleteTitle => 'Test Incomplete';

  @override
  String giftsIncompleteMessage(int answered, int total) {
    return 'You have only answered $answered out of $total questions. Do you really want to finish the test?';
  }

  @override
  String get giftsContinue => 'Continue filling out';

  @override
  String get giftsFinishAnyway => 'Finish anyway';

  @override
  String get giftsReferenceInviteButton => 'Invite a reference';

  @override
  String giftsReferenceInviteShareText(String link) {
    return 'I\'d love it if you could help assess my Spiritual Gifts: $link';
  }

  @override
  String get giftsReferenceScreenTitle => 'Reference Assessment';

  @override
  String get giftsReferenceIntro =>
      'You\'ve been asked to assess someone for their Spiritual Gifts. Please answer the following questions as honestly as possible - this is about your impression of that person, not about yourself.';

  @override
  String get giftsReferenceNameLabel => 'What should we call you? (optional)';

  @override
  String get giftsReferenceNameHint => 'Your name';

  @override
  String get giftsReferenceSubmitButton => 'Send result back';

  @override
  String giftsReferenceShareText(String link) {
    return 'Here\'s my feedback: $link';
  }

  @override
  String get giftsReferenceDoneTitle => 'Thank you!';

  @override
  String get giftsReferenceDoneMessage =>
      'Send your result back to the person who invited you using the button below.';

  @override
  String get giftsReferenceCopyLink => 'Copy link';

  @override
  String get giftsReferenceLinkCopied => 'Link copied to clipboard';

  @override
  String get giftsReferenceImportRejected =>
      'This reference link doesn\'t belong to an invite sent from this device, so it wasn\'t imported.';

  @override
  String get giftsReferenceInvalidLink =>
      'This link is invalid or no longer up to date.';

  @override
  String get giftsReferenceLoadFailed => 'The questions could not be loaded.';

  @override
  String get giftsReferenceImportedMessage =>
      'New reference assessment imported!';

  @override
  String get giftsColumnSelf => 'Self';

  @override
  String get giftsColumnReference => 'Reference';

  @override
  String get giftsColumnTotal => 'Total';

  @override
  String get giftsSortBy => 'Sort by';

  @override
  String get giftsShareCardLabel => 'Top 3 Gifts (Image)';

  @override
  String get valuesShareCardLabel => 'Top Values (Image)';

  @override
  String get goalsShareCardLabel => 'My Goals (Image)';

  @override
  String get connectionsShareCardLabel => 'Connections (Image)';

  @override
  String get personalStyleTitle => 'Personal Style Profile';

  @override
  String get personalStyleGuidance =>
      'For each statement, choose a value between 1 and 6 depending on which of the two statements fits you better.';

  @override
  String get personalStyleSectionOrganisation =>
      'Organisation: Structure vs. Flexibility';

  @override
  String get personalStyleSectionEnergy => 'Energy: People vs. Task';

  @override
  String personalStyleQuestionCounter(int answered, int total) {
    return '$answered of $total answered';
  }

  @override
  String get personalStyleAxisPeople => 'People';

  @override
  String get personalStyleAxisTask => 'Task';

  @override
  String get personalStyleAxisStructured => 'Structured';

  @override
  String get personalStyleAxisUnstructured => 'Unstructured';

  @override
  String get personalStyleResultHeading => 'Your Profile';

  @override
  String get personalStyleIncomplete =>
      'Answer all questions in edit mode first to see your profile.';

  @override
  String get personalStyleShareCardLabel => 'My Profile (Image)';

  @override
  String get exportTitle => 'Final Export';

  @override
  String get leaderInfoButton => 'Leader info';

  @override
  String get leaderInfoTitle => 'Leader info';

  @override
  String get leaderModeUnlocked => 'Leader mode enabled.';

  @override
  String get leaderModeWrongKey =>
      'This link doesn\'t contain a valid leader key.';

  @override
  String get leaderModeSectionTitle => 'Leader Mode';

  @override
  String get leaderModeSectionGuidance =>
      'Leader mode is active on this device - modules show an extra leader-info button with the speaker notes. Turn it off before handing this device to a participant.';

  @override
  String get leaderModeLockButton => 'Turn off leader mode';

  @override
  String get checklistTitle => 'Checklist';

  @override
  String get checklistGuidance =>
      'Check off what you\'ve already packed or taken care of. Add your own items below.';

  @override
  String get checklistItemPersonalItems => 'Personal items';

  @override
  String get checklistItemBible => 'Bible';

  @override
  String get checklistItemWritingUtensils => 'Writing utensils';

  @override
  String get checklistItemCasualClothes => 'Casual clothes';

  @override
  String get checklistItemGiftsValuesTest =>
      'Completed spiritual gifts / values assessment';

  @override
  String get checklistAddItemHint => 'Add your own item';

  @override
  String get checklistAddItemButton => 'Add';

  @override
  String get checklistRemoveItem => 'Remove item';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupGuidance =>
      'All your entries are stored only on this device. Create a backup regularly so nothing is lost if you reinstall the app, switch devices, or browser data gets cleared.';

  @override
  String get backupExportTitle => 'Create backup';

  @override
  String get backupExportGuidance =>
      'Saves all your entries from every module into a file you can, for example, email to yourself or store in the cloud.';

  @override
  String get backupExportButton => 'Export backup';

  @override
  String get backupExportError => 'The backup could not be created.';

  @override
  String get backupImportTitle => 'Restore backup';

  @override
  String get backupImportGuidance =>
      'Restores your entries from a previously exported backup file. Existing entries on this device will be overwritten.';

  @override
  String get backupImportButton => 'Import backup';

  @override
  String get backupImportConfirmTitle => 'Restore backup?';

  @override
  String get backupImportConfirmMessage =>
      'All current entries on this device will be replaced with the data from the backup file. This cannot be undone.';

  @override
  String get backupImportConfirmAction => 'Overwrite and restore';

  @override
  String get backupImportInvalidFile => 'This file isn\'t a valid DFL backup.';

  @override
  String get backupImportError => 'The backup could not be restored.';

  @override
  String get exportSelectionGuidance =>
      'Choose which areas to include in your personal final document.';

  @override
  String get exportGenerateButton => 'Create & share PDF';

  @override
  String get exportEmptyState =>
      'No content to export yet. Fill in a few modules first.';

  @override
  String get exportError =>
      'Something went wrong while creating the PDF. Please try again.';

  @override
  String get exportGenerating => 'Creating PDF …';

  @override
  String get lifeTreeShareGraph => 'Digital Life Tree (Graph)';

  @override
  String get lifeTreeFullscreen => 'Fullscreen Mode';

  @override
  String get lifeTreeExitFullscreen => 'Exit Fullscreen';

  @override
  String lifeTreeShareEvent(String text) {
    return 'Event: $text';
  }

  @override
  String lifeTreeShareNote(String text) {
    return 'Note: $text';
  }

  @override
  String get finish => 'Finish';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get share => 'Share';

  @override
  String get shareTitle => 'What do you want to share?';

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get cancel => 'Cancel';

  @override
  String get shareSubject => 'My results from DFL Weekend';

  @override
  String get shareFooter => 'Created during the DFL Weekend';

  @override
  String get shareKeyTakeaways => 'Key Takeaways:';

  @override
  String get shareDetailsAndNotes => 'Details & Notes:';

  @override
  String get shareIntro => 'Check out my results:';

  @override
  String get spiritualGiftsTitle => 'Spiritual Gifts';

  @override
  String get listeningPrayerTitle => 'Listening Prayer';

  @override
  String shareGoalItem(int index) {
    return 'Goal $index';
  }

  @override
  String shareNoteItem(int index) {
    return 'Note $index';
  }

  @override
  String shareInsightItem(int index) {
    return 'Insight $index';
  }

  @override
  String get shareNoteOrDrawing => 'Note / Drawing';

  @override
  String shareGiftItem(int index, String name) {
    return 'Gift $index: $name';
  }

  @override
  String shareHighlightItem(int index) {
    return 'Highlight $index';
  }

  @override
  String shareImpressionItem(int index) {
    return 'Impression $index';
  }

  @override
  String connectionsSummaryItem(int index) {
    return 'Connection $index';
  }

  @override
  String get feedbackTitle => 'Feedback Form';

  @override
  String get feedbackGuidance =>
      'Please give us your feedback on the seminar so that we can make it even better next time.';

  @override
  String get feedbackCsvColumnCategory => 'Category';

  @override
  String get feedbackCsvColumnQuestion => 'Question';

  @override
  String get feedbackCsvColumnAnswer => 'Answer';

  @override
  String feedbackLabel(int rating) {
    return 'Rating: $rating';
  }

  @override
  String get session1Title => 'Session One: Hello, Good Evening and Welcome';

  @override
  String get session1Desc => 'Welcome and introduction to the DFL weekend.';

  @override
  String get session2Title => 'Session Two: Back to the Future';

  @override
  String get session2Desc => 'Reflection on one\'s own history.';

  @override
  String get session3Title => 'Life Tree – create your personal life tree';

  @override
  String get session3Desc =>
      'Creating your personal life tree in a group setting.';

  @override
  String get session4Title => 'Session Three: The Here and Now';

  @override
  String get session4Desc => 'Present and Identity.';

  @override
  String get session5Title => 'Spiritual Gifts';

  @override
  String get session5Desc => 'Discovery and classification of spiritual gifts.';

  @override
  String get session6Title => 'Values';

  @override
  String get session6Desc =>
      'Find your eight most important values and describe what they mean to you.';

  @override
  String get session7Title => 'Session Four: Pray, Dream, Listen!';

  @override
  String get session7Desc =>
      'Practical introduction and time for listening prayer.';

  @override
  String get session8Title => 'Developing a Vision for the Future';

  @override
  String get session8Desc =>
      'The Big Picture I (Collage) from life tree, gifts, values, and listening prayer.';

  @override
  String get session9Title => 'Session Five: Do you know the way to San Jose';

  @override
  String get session9Desc => 'Outlook and next steps.';

  @override
  String get session10Title => 'Setting 3 Goals';

  @override
  String get session10Desc => 'Personal goal setting in individual sessions.';

  @override
  String get session11Title => 'Group Photo';

  @override
  String get timelineSynthesisTitle => 'Connections';

  @override
  String get timelineSynthesisDesc => 'Discover connections';

  @override
  String get timelineImagineTitle => 'Imagine';

  @override
  String get timelineImagineDesc =>
      'Shape future images and capture your thoughts for the next life phase.';

  @override
  String get timelineUnavailable =>
      'Unable to load the timeline. Please restart the app.';

  @override
  String get session12Title => 'Feedback Form';

  @override
  String get session13Title => 'Personal Style Profile';

  @override
  String get session13Desc =>
      'Discover your preferred working and interaction style.';

  @override
  String get session14Title => 'Checklist';

  @override
  String get session14Desc => 'What to bring and how to prepare.';

  @override
  String get valueGenauigkeit => 'Accuracy';

  @override
  String get valueFamilie => 'Family';

  @override
  String get valuePersEntwicklung => 'Personal Development';

  @override
  String get valueAusfuehrung => 'Execution';

  @override
  String get valueFinanzielleSicherheit => 'Financial Security';

  @override
  String get valueBeitragMitarbeit => 'Contribution';

  @override
  String get valueAufstieg => 'Advancement';

  @override
  String get valueFlexibilitaet => 'Flexibility';

  @override
  String get valueLeistungEnergie => 'Achievement (Energy)';

  @override
  String get valueAbenteuer => 'Adventure';

  @override
  String get valueFreundschaft => 'Friendship';

  @override
  String get valuePrestige => 'Prestige';

  @override
  String get valueAesthetik => 'Aesthetics';

  @override
  String get valueGrosszuegigkeit => 'Generosity';

  @override
  String get valueAnerkennung => 'Recognition';

  @override
  String get valueKuenstlerischerAusdruck => 'Artistic Expression';

  @override
  String get valueGlueck => 'Happiness';

  @override
  String get valuePersGlaube => 'Personal Faith';

  @override
  String get valueEchtheit => 'Authenticity';

  @override
  String get valueHumor => 'Humor';

  @override
  String get valueVerantwortung => 'Responsibility';

  @override
  String get valueGleichgewicht => 'Balance';

  @override
  String get valueUnabhaengigkeit => 'Independence';

  @override
  String get valueSicherheit => 'Security';

  @override
  String get valueHerausforderung => 'Challenge';

  @override
  String get valueIntegritaet => 'Integrity';

  @override
  String get valueSelbstachtung => 'Self-respect';

  @override
  String get valueBefaehigung => 'Empowerment';

  @override
  String get valueLernen => 'Learning';

  @override
  String get valueDienst => 'Service';

  @override
  String get valueWettbewerb => 'Competition';

  @override
  String get valueFreizeit => 'Leisure';

  @override
  String get valueBestaendigkeit => 'Consistency';

  @override
  String get valueAnpassung => 'Adaptation';

  @override
  String get valueWohnort => 'Residence';

  @override
  String get valueToleranz => 'Tolerance';

  @override
  String get valueKoerperlicheFitnessGesundheit => 'Physical Fitness & Health';

  @override
  String get valueLiebe => 'Love';

  @override
  String get valueTradition => 'Tradition';

  @override
  String get valueKontrolle => 'Control';

  @override
  String get valueAusdauerBeharrlichkeit => 'Endurance - Perseverance';

  @override
  String get valueVielfaeltigkeit => 'Diversity';

  @override
  String get valueKooperation => 'Cooperation';

  @override
  String get valueNatur => 'Nature';

  @override
  String get valueEinfluss => 'Influence';

  @override
  String get valueKreativitaet => 'Creativity';

  @override
  String get valueOrganisation => 'Organization';

  @override
  String get valueEffektivitaet => 'Effectiveness';

  @override
  String get valueFriede => 'Peace';

  @override
  String get valueFairness => 'Fairness';

  @override
  String get valueLoyalitaet => 'Loyalty';

  @override
  String get valuesNoValuesSelected => 'No values selected yet.';

  @override
  String get valuesSelectEightFirst =>
      'Please select 8 values in Phase 1 (Rating) first.';

  @override
  String get connectionsColLifeTree => 'Life Tree';

  @override
  String get connectionsColValues => 'Values';

  @override
  String get connectionsColGifts => 'Gifts';

  @override
  String get connectionsColPrayer => 'Listening Prayer';

  @override
  String get connectionsColGoals => 'Goals';

  @override
  String get connectionsColPersonalStyle => 'Profile';

  @override
  String get connectionsGroupedByColor => 'Grouped by Color';

  @override
  String get connectionsMatrixView => 'Matrix View';

  @override
  String connectionsColorGroup(int count) {
    return 'Color Group ($count)';
  }

  @override
  String get connectionsNoContent =>
      'No key takeaways yet. Please edit at least one module (Life Tree, Values, Gifts, or Listening Prayer) first.';

  @override
  String get connectionsGuidance =>
      'Sort cards within a column by drag & drop. Assign each card a color to mark commonalities.';

  @override
  String get connectionsAssignColor => 'Assign Color';

  @override
  String get connectionsColorNone => 'No Color';

  @override
  String get connectionsColorRed => 'Red';

  @override
  String get connectionsColorBlue => 'Blue';

  @override
  String get connectionsColorGreen => 'Green';

  @override
  String get connectionsColorGold => 'Yellow';

  @override
  String get imagineLabelPast => 'Past';

  @override
  String get imagineLabelFuture => 'Future';

  @override
  String get imagineSubtitlePast => 'Choose an image for your past';

  @override
  String get imagineSubtitleFuture => 'Choose an image for your future';

  @override
  String get imagineNoImagesSelected => 'No images selected yet.';

  @override
  String get imagineLabelCombined => 'Past + Future (one image)';

  @override
  String get leaderMaterialsTitle => 'Leader materials';

  @override
  String get leaderBookletTitle => 'Leader booklet as PDF';

  @override
  String get leaderBookletDescription =>
      'All leader info (checklist, team training and all sessions) as a PDF to save, print or share.';

  @override
  String get leaderBookletError => 'The PDF could not be created.';

  @override
  String get leaderTemplatesTitle => 'Templates';

  @override
  String get leaderTemplateSchedulesTitle =>
      'Schedules: listening prayer & conversations';

  @override
  String get leaderTemplateSchedulesDescription =>
      'Blank schedules to print (PDF).';

  @override
  String get leaderTemplateCertificateTitle => 'Certificate';

  @override
  String get leaderTemplateCertificateDescription =>
      'Certificate of participation as a PDF – with names entered here or to fill in by hand.';

  @override
  String get leaderTemplateError => 'The template could not be opened.';

  @override
  String get leaderDownload => 'Download';

  @override
  String get certificateTitle => 'Certificate';

  @override
  String get certificateParticipated =>
      'has successfully taken part in the course';

  @override
  String get certificateCourse =>
      'Design for Life – Discover God\'s plan for your life';

  @override
  String get certificateDescription =>
      'Through reflection on life events, gifts and values, possible directions for the personal path of life with God were worked out in prayer.';

  @override
  String get certificateVerse =>
      'For we are God\'s masterpiece. He has created us anew in Christ Jesus, so we can do the good things he planned for us long ago.';

  @override
  String get certificateVerseRef => 'Ephesians 2:10';

  @override
  String get certificateSignature => 'Signature';

  @override
  String get certificatePlaceDate => 'Place, date';

  @override
  String get scheduleTime => 'Time';

  @override
  String get scheduleWho => 'Who';

  @override
  String get scheduleConversationLeader => 'Conversation leader';

  @override
  String get scheduleListeningPrayerTitle => 'Listening prayer';

  @override
  String get scheduleConversationTitle => 'Personal conversation';

  @override
  String get leaderCertificateNames => 'Names (one per line)';

  @override
  String get leaderCertificateNamesHint =>
      'Leave empty to write the name by hand.';

  @override
  String get leaderCertificatePlace => 'Place';

  @override
  String get leaderCertificateDate => 'Date';

  @override
  String get leaderCertificateCreate => 'Create certificates';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageAuto => 'Automatic (device language)';

  @override
  String get languageDraft => 'Draft – machine translated';

  @override
  String get leaderChecklistAddItem => 'Add your own item';

  @override
  String get leaderChecklistNewItemHint => 'Your own item …';

  @override
  String get leaderChecklistRemoveItem => 'Remove item';

  @override
  String get leaderPersonalNotesTitle => 'My notes';

  @override
  String get leaderPersonalNotesHint =>
      'Your own notes on this session (stored only on this device) …';
}
