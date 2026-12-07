import 'package:design_for_life/core/blocs/entry_list_bloc.dart';

class ListeningPrayerBloc extends EntryListBloc {
  /// Fester Speicherschlüssel: Der Standard (runtimeType) wird im
  /// Web-Release minifiziert und ändert sich mit jedem Build.
  @override
  String get storagePrefix => 'ListeningPrayerBloc';

  ListeningPrayerBloc() : super();
}
