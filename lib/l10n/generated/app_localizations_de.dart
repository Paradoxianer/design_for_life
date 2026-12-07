// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'DFL Wochenende';

  @override
  String get splitViewSelectModule =>
      'Wähle links ein Modul aus, um es hier zu öffnen.';

  @override
  String get notes => 'Notizen';

  @override
  String get notesEmptyState => 'Keine Notizen vorhanden.';

  @override
  String get entryTakePhoto => 'Foto aufnehmen';

  @override
  String get entryChooseFromGallery => 'Aus Galerie wählen';

  @override
  String get groupPhotoGuidance =>
      'Halte hier eure gemeinsamen Momente vom Wochenende fest.';

  @override
  String get groupPhotoHint =>
      'Wer ist auf dem Bild zu sehen? Was war besonders?';

  @override
  String get groupPhotoEmptyState => 'Noch kein Gruppenfoto vorhanden.';

  @override
  String get notesGuidance =>
      'Schreibe auf, was dir in dieser Einheit wichtig geworden ist.';

  @override
  String get photosAndSlides => 'Fotos & Slides';

  @override
  String get notesHint => 'Deine Gedanken hier...';

  @override
  String get editMode => 'Bearbeiten';

  @override
  String get resultMode => 'Ergebnis';

  @override
  String get keyTakeaways => 'Wichtigste Erkenntnisse';

  @override
  String get takeawayHint => 'Gib hier deine Erkenntnis ein...';

  @override
  String get listeningPrayer => 'Hörendes Gebet';

  @override
  String get listeningPrayerGuidance =>
      'Halte deine Eindrücke während des hörenden Gebets fest. Neue Felder erscheinen automatisch beim Schreiben.';

  @override
  String get impressionHint => 'Schreibe deinen Eindruck hier...';

  @override
  String get assignedTo => 'Für:';

  @override
  String get receivedImpressions => 'Empfangene Eindrücke';

  @override
  String get ownImpressions => 'Eigene Eindrücke';

  @override
  String get threeHighlights => '3 Highlights aus dem hörenden Gebet';

  @override
  String get goalsTitle => 'SMART Ziele';

  @override
  String get goalsGuidance =>
      'Definiere genau 3 Ziele für deinen Weg. Nutze den SMART-Check, um sicherzustellen, dass sie umsetzbar sind.';

  @override
  String goalNumber(int number) {
    return 'Ziel $number';
  }

  @override
  String get goalHint => 'Was möchtest du erreichen?';

  @override
  String get smartCheck => 'Überprüfe, ob dein Ziel \"SMART\" ist:';

  @override
  String get smartSpecific => 'Spezifisch';

  @override
  String get smartSpecificDesc =>
      'Ist das Ziel präzise und eindeutig formuliert?';

  @override
  String get smartMeasurable => 'Messbar';

  @override
  String get smartMeasurableDesc =>
      'Gibt es klare Kriterien oder Zahlen, um den Erfolg zu prüfen?';

  @override
  String get smartAchievable => 'Attraktiv';

  @override
  String get smartAchievableDesc =>
      'Ist das Ziel für dich attraktiv und realistisch umsetzbar?';

  @override
  String get smartRelevant => 'Relevant';

  @override
  String get smartRelevantDesc =>
      'Bringt dich dieses Ziel auf deinem Weg wirklich weiter?';

  @override
  String get smartTimeBound => 'Terminiert';

  @override
  String get smartTimeBoundDesc =>
      'Gibt es einen klaren Termin oder Zeitrahmen?';

  @override
  String get valuesTitle => 'Werte herausfinden';

  @override
  String get valuesPhase1Title => 'Bewertung';

  @override
  String get valuesPhase1Guidance =>
      'Gehe die Liste durch und bewerte jeden Wert:\n1 = Sehr wichtig für mich\n2 = Wichtig für mich\n3 = Weniger wichtig für mich\n\nZiel: Wähle genau 8 Werte mit der Bewertung \'1\' aus.';

  @override
  String valuesSelectionStatus(int count) {
    return 'Wähle genau 8 Werte mit \"1\". Aktuell: $count / 8';
  }

  @override
  String valuesSelectionMissing(int count) {
    return 'Du hast aktuell $count von 8 Werten ausgewählt. Für ein optimales Ergebnis sollten es genau 8 sein. Möchtest du trotzdem fortfahren?';
  }

  @override
  String get valuesPhase2Title => 'Persönliche Definition';

  @override
  String get valuesPhase2Guidance =>
      'Sortiere deine Top-8 Werte per Drag & Drop nach ihrer Priorität für dich. Definiere dann kurz, was dieser Wert für dich ganz persönlich bedeutet. Die ersten 3 Plätze sind deine absoluten Key Takeaways.';

  @override
  String get valuesDefinitionLabel => 'Meine Definition';

  @override
  String get valuesDefinitionHint => 'Was bedeutet dieser Wert für mich?';

  @override
  String get valuesPhase3Title => 'Reflektion & Zukunft';

  @override
  String get valuesPhase3Guidance =>
      'Übernimm Verantwortung für deine Werte und blicke nach vorne.';

  @override
  String get valuesReflectionLabel =>
      'Was denkst du über deine Auswahl? Gab es Überraschungen?';

  @override
  String get valuesReflectionHint => 'Deine Gedanken hier...';

  @override
  String get valuesNextPhaseLabel =>
      'Beschreibe deinen nächsten Lebensabschnitt (z.B. neuer Job, Rente):';

  @override
  String get valuesNextPhaseHint => 'Zukünftige Phase...';

  @override
  String get valuesNextPhaseValuesGuidance =>
      'Wähle bis zu 8 Werte aus der Liste, die für diesen neuen Abschnitt besonders wichtig sein werden (klicke in der gewünschten Reihenfolge):';

  @override
  String get valuesResultTitle => 'Meine Top 8 Werte';

  @override
  String get valuesShareSectionTitle => 'Meine wichtigsten Werte';

  @override
  String get lifeTreeTitle => 'Mein Lebensbaum';

  @override
  String get lifeTreeDigital => 'Digitaler Lebensbaum';

  @override
  String get lifeTreeAnalog => 'Notizen & Zeichnungen';

  @override
  String get lifeTreeStart => 'Lebensbaum starten (Geburt)';

  @override
  String get lifeTreeBirth => 'Geburt';

  @override
  String get lifeTreeNodeHint => 'Ereignis...';

  @override
  String get lifeTreeAddChild => '+ Kind';

  @override
  String get lifeTreeAddSibling => '+ Geschwister';

  @override
  String get lifeTreeEditNote => 'Notiz bearbeiten';

  @override
  String get lifeTreeShowNotes => 'Notizen anzeigen';

  @override
  String get lifeTreeNoteHint => 'Deine Gedanken...';

  @override
  String get lifeTreeSaveNote => 'Speichern';

  @override
  String get lifeTreeDeleteNote => 'Schließen / Löschen';

  @override
  String get giftsLoading => 'Lade Fragen...';

  @override
  String giftsQuestionCounter(int current, int total) {
    return 'Frage $current von $total';
  }

  @override
  String get giftsRating0 => 'Gar nicht';

  @override
  String get giftsRating1 => 'Kaum';

  @override
  String get giftsRating2 => 'Wenig';

  @override
  String get giftsRating3 => 'Teilweise';

  @override
  String get giftsRating4 => 'Viel';

  @override
  String get giftsRating5 => 'Sehr stark';

  @override
  String get giftsRankingTitle => 'Deine Gaben-Rangliste';

  @override
  String get giftsRankingGuidance =>
      'Tippe auf eine Gabe, um Details und Bibelstellen zu sehen. Deine Top 3 werden automatisch übernommen.';

  @override
  String get giftsDormantHeading => 'Latente Gaben';

  @override
  String get giftsDormantGuidance =>
      'Diese Gaben sind ebenfalls stark ausgeprägt, aber (noch) nicht unter deinen Top 3.';

  @override
  String get giftsOtherHeading => 'Weitere Gaben';

  @override
  String giftsScorePoints(int score) {
    return '$score Pkt.';
  }

  @override
  String get giftsMeaning => 'Bedeutung';

  @override
  String get giftsDescription => 'Beschreibung';

  @override
  String get giftsBibleReferences => 'Bibelstellen';

  @override
  String bibleReferenceOpenFailed(String reference) {
    return 'Konnte \"$reference\" nicht öffnen';
  }

  @override
  String get giftsIncompleteTitle => 'Test unvollständig';

  @override
  String giftsIncompleteMessage(int answered, int total) {
    return 'Du hast erst $answered von $total Fragen beantwortet. Möchtest du den Test wirklich abschließen?';
  }

  @override
  String get giftsContinue => 'Weiter ausfüllen';

  @override
  String get giftsFinishAnyway => 'Trotzdem beenden';

  @override
  String get giftsReferenceInviteButton => 'Referenz einladen';

  @override
  String giftsReferenceInviteShareText(String link) {
    return 'Ich würde mich freuen, wenn du mich bei meinem Geistesgabentest einschätzt: $link';
  }

  @override
  String get giftsReferenceScreenTitle => 'Referenz-Einschätzung';

  @override
  String get giftsReferenceIntro =>
      'Du wurdest gebeten, jemanden bei einem Geistesgabentest einzuschätzen. Bitte beantworte die folgenden Fragen so ehrlich wie möglich - es geht um deinen Eindruck von dieser Person, nicht um dich selbst.';

  @override
  String get giftsReferenceNameLabel =>
      'Wie sollen wir dich nennen? (optional)';

  @override
  String get giftsReferenceNameHint => 'Dein Name';

  @override
  String get giftsReferenceSubmitButton => 'Ergebnis zurücksenden';

  @override
  String giftsReferenceShareText(String link) {
    return 'Hier ist meine Rückmeldung: $link';
  }

  @override
  String get giftsReferenceDoneTitle => 'Danke!';

  @override
  String get giftsReferenceDoneMessage =>
      'Sende dein Ergebnis über den Button unten an die Person zurück, die dich eingeladen hat.';

  @override
  String get giftsReferenceCopyLink => 'Link kopieren';

  @override
  String get giftsReferenceLinkCopied => 'Link in die Zwischenablage kopiert';

  @override
  String get giftsReferenceImportRejected =>
      'Dieser Referenz-Link gehört zu keiner Einladung, die du von diesem Gerät aus verschickt hast, und wurde deshalb nicht übernommen.';

  @override
  String get giftsReferenceInvalidLink =>
      'Dieser Link ist ungültig oder nicht mehr aktuell.';

  @override
  String get giftsReferenceLoadFailed =>
      'Die Fragen konnten nicht geladen werden.';

  @override
  String get giftsReferenceImportedMessage =>
      'Neue Referenz-Einschätzung importiert!';

  @override
  String get giftsColumnSelf => 'Eigene';

  @override
  String get giftsColumnReference => 'Fremd';

  @override
  String get giftsColumnTotal => 'Gesamt';

  @override
  String get giftsSortBy => 'Sortieren nach';

  @override
  String get giftsShareCardLabel => 'Top 3 Gaben (Bild)';

  @override
  String get valuesShareCardLabel => 'Top Werte (Bild)';

  @override
  String get goalsShareCardLabel => 'Meine Ziele (Bild)';

  @override
  String get connectionsShareCardLabel => 'Verknüpfungen (Bild)';

  @override
  String get personalStyleTitle => 'Persönlichkeitsprofil';

  @override
  String get personalStyleGuidance =>
      'Wähle bei jeder Aussage einen Wert zwischen 1 und 6, je nachdem, welche der beiden Aussagen eher auf dich zutrifft.';

  @override
  String get personalStyleSectionOrganisation =>
      'Organisation: Struktur vs. Flexibilität';

  @override
  String get personalStyleSectionEnergy => 'Energie: Mensch vs. Aufgabe';

  @override
  String personalStyleQuestionCounter(int answered, int total) {
    return '$answered von $total beantwortet';
  }

  @override
  String get personalStyleAxisPeople => 'Mensch';

  @override
  String get personalStyleAxisTask => 'Aufgabe';

  @override
  String get personalStyleAxisStructured => 'Strukturiert';

  @override
  String get personalStyleAxisUnstructured => 'Unstrukturiert';

  @override
  String get personalStyleResultHeading => 'Dein Profil';

  @override
  String get personalStyleIncomplete =>
      'Beantworte im Bearbeitungsmodus zunächst alle Fragen, um dein Profil zu sehen.';

  @override
  String get personalStyleShareCardLabel => 'Mein Profil (Bild)';

  @override
  String get exportTitle => 'Abschluss-Export';

  @override
  String get leaderInfoButton => 'Leiter-Info';

  @override
  String get leaderInfoTitle => 'Leiter-Info';

  @override
  String get leaderModeUnlocked => 'Leiter-Modus aktiviert.';

  @override
  String get leaderModeWrongKey =>
      'Dieser Link enthält keinen gültigen Leiter-Schlüssel.';

  @override
  String get leaderModeSectionTitle => 'Leiter-Modus';

  @override
  String get leaderModeSectionGuidance =>
      'Auf diesem Gerät ist der Leiter-Modus aktiv - in den Modulen ist zusätzlich der Leiter-Info-Button mit den Sprechernotizen sichtbar. Deaktivieren, bevor du das Gerät an einen Teilnehmer weitergibst.';

  @override
  String get leaderModeLockButton => 'Leiter-Modus deaktivieren';

  @override
  String get checklistTitle => 'Checkliste';

  @override
  String get checklistGuidance =>
      'Hake ab, was du bereits eingepackt bzw. erledigt hast. Du kannst unten eigene Punkte ergänzen.';

  @override
  String get checklistItemPersonalItems => 'Persönliche Sachen';

  @override
  String get checklistItemBible => 'Bibel';

  @override
  String get checklistItemWritingUtensils => 'Schreibzeug';

  @override
  String get checklistItemCasualClothes => 'Freizeitkleidung';

  @override
  String get checklistItemGiftsValuesTest =>
      'Ausgefüllter Gabentest / Wertefragebogen';

  @override
  String get checklistAddItemHint => 'Eigenen Punkt hinzufügen';

  @override
  String get checklistAddItemButton => 'Hinzufügen';

  @override
  String get checklistRemoveItem => 'Punkt entfernen';

  @override
  String get backupTitle => 'Sicherung';

  @override
  String get backupGuidance =>
      'Alle deine Eingaben bleiben nur auf diesem Gerät gespeichert. Erstelle regelmäßig eine Sicherung, damit nichts verloren geht, falls du die App neu installierst, das Gerät wechselst oder Browserdaten gelöscht werden.';

  @override
  String get backupExportTitle => 'Sicherung erstellen';

  @override
  String get backupExportGuidance =>
      'Speichert alle deine Eingaben aus allen Modulen in einer Datei, die du z.B. per Mail an dich selbst schicken oder in der Cloud ablegen kannst.';

  @override
  String get backupExportButton => 'Sicherung exportieren';

  @override
  String get backupExportError => 'Die Sicherung konnte nicht erstellt werden.';

  @override
  String get backupImportTitle => 'Sicherung wiederherstellen';

  @override
  String get backupImportGuidance =>
      'Stellt deine Eingaben aus einer zuvor exportierten Sicherungsdatei wieder her. Bereits vorhandene Eingaben auf diesem Gerät werden dabei überschrieben.';

  @override
  String get backupImportButton => 'Sicherung importieren';

  @override
  String get backupImportConfirmTitle => 'Sicherung wiederherstellen?';

  @override
  String get backupImportConfirmMessage =>
      'Alle aktuellen Eingaben auf diesem Gerät werden durch die Daten aus der Sicherungsdatei ersetzt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get backupImportConfirmAction => 'Überschreiben und wiederherstellen';

  @override
  String get backupImportInvalidFile =>
      'Diese Datei ist keine gültige DFL-Sicherung.';

  @override
  String get backupImportError =>
      'Die Sicherung konnte nicht wiederhergestellt werden.';

  @override
  String get exportSelectionGuidance =>
      'Wähle aus, welche Bereiche in dein persönliches Abschlussdokument aufgenommen werden sollen.';

  @override
  String get exportGenerateButton => 'PDF erstellen & teilen';

  @override
  String get exportEmptyState =>
      'Noch keine Inhalte zum Exportieren vorhanden. Fülle zuerst ein paar Module aus.';

  @override
  String get exportError =>
      'Beim Erstellen des PDFs ist ein Fehler aufgetreten. Bitte versuche es erneut.';

  @override
  String get exportGenerating => 'PDF wird erstellt …';

  @override
  String get lifeTreeShareGraph => 'Digitaler Lebensbaum (Grafik)';

  @override
  String get lifeTreeFullscreen => 'Vollbildmodus';

  @override
  String get lifeTreeExitFullscreen => 'Vollbild beenden';

  @override
  String lifeTreeShareEvent(String text) {
    return 'Ereignis: $text';
  }

  @override
  String lifeTreeShareNote(String text) {
    return 'Notiz: $text';
  }

  @override
  String get finish => 'Abschließen';

  @override
  String get next => 'Weiter';

  @override
  String get previous => 'Zurück';

  @override
  String get share => 'Teilen';

  @override
  String get shareTitle => 'Was möchtest du teilen?';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get deselectAll => 'Nichts auswählen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get shareSubject => 'Meine Ergebnisse vom DFL-Wochenende';

  @override
  String get shareFooter => 'Erstellt während des DFL-Wochenendes';

  @override
  String get shareKeyTakeaways => 'Wichtigste Erkenntnisse:';

  @override
  String get shareDetailsAndNotes => 'Details & Notizen:';

  @override
  String get shareIntro => 'Schau dir meine Ergebnisse an:';

  @override
  String get spiritualGiftsTitle => 'Geistesgaben';

  @override
  String get listeningPrayerTitle => 'Hörendes Gebet';

  @override
  String shareGoalItem(int index) {
    return 'Ziel $index';
  }

  @override
  String shareNoteItem(int index) {
    return 'Notiz $index';
  }

  @override
  String shareInsightItem(int index) {
    return 'Erkenntnis $index';
  }

  @override
  String get shareNoteOrDrawing => 'Notiz / Zeichnung';

  @override
  String shareGiftItem(int index, String name) {
    return 'Gabe $index: $name';
  }

  @override
  String shareHighlightItem(int index) {
    return 'Highlight $index';
  }

  @override
  String shareImpressionItem(int index) {
    return 'Eindruck $index';
  }

  @override
  String connectionsSummaryItem(int index) {
    return 'Connection $index';
  }

  @override
  String get feedbackTitle => 'Feedbackbogen';

  @override
  String get feedbackGuidance =>
      'Bitte gib uns deine Rückmeldung zum Seminar, damit wir beim nächsten Mal es noch besser gestalten können.';

  @override
  String get feedbackCsvColumnCategory => 'Kategorie';

  @override
  String get feedbackCsvColumnQuestion => 'Frage';

  @override
  String get feedbackCsvColumnAnswer => 'Antwort';

  @override
  String feedbackLabel(int rating) {
    return 'Bewertung: $rating';
  }

  @override
  String get session1Title => 'Einheit Eins: Hallo, Guten Abend und Willkommen';

  @override
  String get session1Desc => 'Begrüßung und Einführung in das DFL Wochenende.';

  @override
  String get session2Title => 'Einheit Zwei: Zurück in die Zukunft';

  @override
  String get session2Desc => 'Reflektion über die eigene Geschichte.';

  @override
  String get session3Title =>
      'Lebensbaum – erstelle deinen persönlichen Lebensbaum';

  @override
  String get session3Desc =>
      'Erstellung des persönlichen Lebensbaums in der Gruppe.';

  @override
  String get session4Title => 'Einheit Drei: Das Hier und Jetzt';

  @override
  String get session4Desc => 'Gegenwart und Identität.';

  @override
  String get session5Title => 'Gaben';

  @override
  String get session5Desc => 'Entdeckung und Einordnung der geistlichen Gaben.';

  @override
  String get session6Title => 'Werte';

  @override
  String get session6Desc =>
      'Finde deine acht wichtigsten Werte heraus und beschreibe, was sie für dich bedeuten.';

  @override
  String get session7Title => 'Einheit Vier: Bete, Träume, Höre!';

  @override
  String get session7Desc =>
      'Praktische Einführung und Zeit des hörenden Gebets.';

  @override
  String get session8Title => 'Entwicklung einer Zukunftidee';

  @override
  String get session8Desc =>
      'The Big Picture I (Collage) aus Lebensbaum, Gaben, Werten und hörendem Gebet.';

  @override
  String get session9Title => 'Einheit Fünf: Weißt Du den Weg nach San Jose';

  @override
  String get session9Desc => 'Ausblick und nächste Schritte.';

  @override
  String get session10Title => '3 Ziele festlegen';

  @override
  String get session10Desc => 'Persönliche Zielsetzung in Einzelgesprächen.';

  @override
  String get session11Title => 'Gruppenfoto';

  @override
  String get timelineSynthesisTitle => 'Verknüpfungen';

  @override
  String get timelineSynthesisDesc => 'Entdecke Zusammenhänge';

  @override
  String get timelineImagineTitle => 'Imagine';

  @override
  String get timelineImagineDesc =>
      'Gestalte Zukunftsbilder und halte deine Gedanken zur nächsten Lebensphase fest.';

  @override
  String get timelineUnavailable =>
      'Timeline konnte nicht geladen werden. Bitte starte die App neu.';

  @override
  String get session12Title => 'Feedbackbogen';

  @override
  String get session13Title => 'Persönlichkeitsprofil';

  @override
  String get session13Desc =>
      'Entdecke deinen bevorzugten Arbeits- und Interaktionsstil.';

  @override
  String get session14Title => 'Checkliste';

  @override
  String get session14Desc =>
      'Was du mitbringen musst und wie du dich vorbereitest.';

  @override
  String get valueGenauigkeit => 'Genauigkeit';

  @override
  String get valueFamilie => 'Familie';

  @override
  String get valuePersEntwicklung => 'pers. Entwicklung';

  @override
  String get valueAusfuehrung => 'Ausführung';

  @override
  String get valueFinanzielleSicherheit => 'finanzielle Sicherheit';

  @override
  String get valueBeitragMitarbeit => 'Beitrag/Mitarbeit';

  @override
  String get valueAufstieg => 'Aufstieg';

  @override
  String get valueFlexibilitaet => 'Flexibilität';

  @override
  String get valueLeistungEnergie => 'Leistung (Energie)';

  @override
  String get valueAbenteuer => 'Abenteuer';

  @override
  String get valueFreundschaft => 'Freundschaft';

  @override
  String get valuePrestige => 'Prestige';

  @override
  String get valueAesthetik => 'Ästhetik';

  @override
  String get valueGrosszuegigkeit => 'Großzügigkeit';

  @override
  String get valueAnerkennung => 'Anerkennung';

  @override
  String get valueKuenstlerischerAusdruck => 'künstlerischer Ausdruck';

  @override
  String get valueGlueck => 'Glück';

  @override
  String get valuePersGlaube => 'pers. Glaube';

  @override
  String get valueEchtheit => 'Echtheit';

  @override
  String get valueHumor => 'Humor';

  @override
  String get valueVerantwortung => 'Verantwortung';

  @override
  String get valueGleichgewicht => 'Gleichgewicht';

  @override
  String get valueUnabhaengigkeit => 'Unabhängigkeit';

  @override
  String get valueSicherheit => 'Sicherheit';

  @override
  String get valueHerausforderung => 'Herausforderung';

  @override
  String get valueIntegritaet => 'Integrität';

  @override
  String get valueSelbstachtung => 'Selbstachtung';

  @override
  String get valueBefaehigung => 'Befähigung';

  @override
  String get valueLernen => 'Lernen';

  @override
  String get valueDienst => 'Dienst';

  @override
  String get valueWettbewerb => 'Wettbewerb';

  @override
  String get valueFreizeit => 'Freizeit';

  @override
  String get valueBestaendigkeit => 'Beständigkeit';

  @override
  String get valueAnpassung => 'Anpassung';

  @override
  String get valueWohnort => 'Wohnort';

  @override
  String get valueToleranz => 'Toleranz';

  @override
  String get valueKoerperlicheFitnessGesundheit =>
      'körperliche Fitness + Gesundheit';

  @override
  String get valueLiebe => 'Liebe';

  @override
  String get valueTradition => 'Tradition';

  @override
  String get valueKontrolle => 'Kontrolle';

  @override
  String get valueAusdauerBeharrlichkeit => 'Ausdauer - Beharrlichkeit';

  @override
  String get valueVielfaeltigkeit => 'Vielfältigkeit';

  @override
  String get valueKooperation => 'Kooperation';

  @override
  String get valueNatur => 'Natur';

  @override
  String get valueEinfluss => 'Einfluss';

  @override
  String get valueKreativitaet => 'Kreativität';

  @override
  String get valueOrganisation => 'Organisation';

  @override
  String get valueEffektivitaet => 'Effektivität';

  @override
  String get valueFriede => 'Friede';

  @override
  String get valueFairness => 'Fairness';

  @override
  String get valueLoyalitaet => 'Loyalität';

  @override
  String get valuesNoValuesSelected => 'Noch keine Werte ausgewählt.';

  @override
  String get valuesSelectEightFirst =>
      'Bitte wähle zuerst 8 Werte in Phase 1 (Bewertung) aus.';

  @override
  String get connectionsColLifeTree => 'Lebensbaum';

  @override
  String get connectionsColValues => 'Werte';

  @override
  String get connectionsColGifts => 'Gaben';

  @override
  String get connectionsColPrayer => 'Hörendes Gebet';

  @override
  String get connectionsColGoals => 'Ziele';

  @override
  String get connectionsColPersonalStyle => 'Profil';

  @override
  String get connectionsGroupedByColor => 'Nach Farben gruppiert';

  @override
  String get connectionsMatrixView => 'Matrix-Ansicht';

  @override
  String connectionsColorGroup(int count) {
    return 'Farbgruppe ($count)';
  }

  @override
  String get connectionsNoContent =>
      'Noch keine Key-Takeaways vorhanden. Bearbeite zuerst mindestens ein Modul (Lebensbaum, Werte, Gaben oder Hörendes Gebet).';

  @override
  String get connectionsGuidance =>
      'Ordne Karten innerhalb einer Spalte per Drag & Drop. Weise jeder Karte eine Farbe zu, um Gemeinsamkeiten zu markieren.';

  @override
  String get connectionsAssignColor => 'Farbe zuweisen';

  @override
  String get connectionsColorNone => 'Keine Farbe';

  @override
  String get connectionsColorRed => 'Rot';

  @override
  String get connectionsColorBlue => 'Blau';

  @override
  String get connectionsColorGreen => 'Grün';

  @override
  String get connectionsColorGold => 'Gelb';

  @override
  String get imagineLabelPast => 'Vergangenheit';

  @override
  String get imagineLabelFuture => 'Zukunft';

  @override
  String get imagineSubtitlePast => 'Wähle ein Bild für deine Vergangenheit';

  @override
  String get imagineSubtitleFuture => 'Wähle ein Bild für deine Zukunft';

  @override
  String get imagineNoImagesSelected => 'Noch keine Bilder ausgewählt.';

  @override
  String get imagineLabelCombined => 'Vergangenheit + Zukunft (ein Bild)';

  @override
  String get leaderMaterialsTitle => 'Leiter-Material';

  @override
  String get leaderBookletTitle => 'Leiterheft als PDF';

  @override
  String get leaderBookletDescription =>
      'Alle Leiter-Infos (Checkliste, Mitarbeiterschulung und alle Einheiten) als PDF zum Speichern, Drucken oder Weitergeben.';

  @override
  String get leaderBookletError => 'Das PDF konnte nicht erstellt werden.';

  @override
  String get leaderTemplatesTitle => 'Vorlagen';

  @override
  String get leaderTemplateSchedulesTitle =>
      'Zeitpläne: Hörendes Gebet & Gespräche';

  @override
  String get leaderTemplateSchedulesDescription =>
      'Leere Zeitpläne zum Ausdrucken (PDF).';

  @override
  String get leaderTemplateCertificateTitle => 'Urkunde';

  @override
  String get leaderTemplateCertificateDescription =>
      'Teilnahme-Urkunde als PDF – mit Namen aus der App oder zum Handausfüllen.';

  @override
  String get leaderTemplateError => 'Die Vorlage konnte nicht geöffnet werden.';

  @override
  String get leaderDownload => 'Herunterladen';

  @override
  String get certificateTitle => 'Zertifikat';

  @override
  String get certificateParticipated => 'hat erfolgreich am Kurs';

  @override
  String get certificateCourse =>
      'Design for Life – Den Plan Gottes für dein Leben entdecken';

  @override
  String get certificateDescription =>
      'Durch Reflexion von Lebensereignissen, Gaben und Werten wurde im Gebet mögliche Richtungen für den persönlichen Lebensweg mit Gott herausgearbeitet.';

  @override
  String get certificateVerse =>
      'Denn was wir sind, ist Gottes Werk; er hat uns durch Jesus Christus dazu geschaffen, das zu tun, was gut und richtig ist. Gott hat alles, was wir tun sollen, vorbereitet; an uns ist es nun, das Vorbereitete auszuführen.';

  @override
  String get certificateVerseRef => 'Epheser 2,10';

  @override
  String get certificateSignature => 'Unterschrift';

  @override
  String get certificatePlaceDate => 'Ort, Datum';

  @override
  String get scheduleTime => 'Uhrzeit';

  @override
  String get scheduleWho => 'Wer';

  @override
  String get scheduleConversationLeader => 'Gesprächsleiter';

  @override
  String get scheduleListeningPrayerTitle => 'Hörendes Gebet';

  @override
  String get scheduleConversationTitle => 'Persönliches Gespräch';

  @override
  String get leaderCertificateNames => 'Namen (einer pro Zeile)';

  @override
  String get leaderCertificateNamesHint =>
      'Leer lassen, um den Namen von Hand einzutragen.';

  @override
  String get leaderCertificatePlace => 'Ort';

  @override
  String get leaderCertificateDate => 'Datum';

  @override
  String get leaderCertificateCreate => 'Urkunden erstellen';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageAuto => 'Automatisch (Gerätesprache)';

  @override
  String get languageDraft => 'Entwurf – maschinell übersetzt';

  @override
  String get leaderChecklistAddItem => 'Eigenen Punkt hinzufügen';

  @override
  String get leaderChecklistNewItemHint => 'Eigener Punkt …';

  @override
  String get leaderChecklistRemoveItem => 'Punkt entfernen';

  @override
  String get leaderPersonalNotesTitle => 'Meine Notizen';

  @override
  String get leaderPersonalNotesHint =>
      'Eigene Notizen zu dieser Einheit (nur auf diesem Gerät gespeichert) …';
}
