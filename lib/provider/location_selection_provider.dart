import 'package:eaticket_user_app/model/location_selection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocationSelectionNotifier extends StateNotifier<LocationSelection?> {
  LocationSelectionNotifier() : super(null);

  void setLocationSelection(LocationSelection? selection) {
    state = selection;
  }

  void toggleLocationSelection() {
    if (state == null) {
      // If no location is selected, default to eat-in
      state = LocationSelection.eatin;
    } else if (state == LocationSelection.eatin) {
      // Toggle from eat-in to takeout
      state = LocationSelection.takeout;
    } else {
      // Toggle from takeout to eat-in
      state = LocationSelection.eatin;
    }
  }
}

final locationSelectionProvider =
    StateNotifierProvider<LocationSelectionNotifier, LocationSelection?>(
  (ref) => LocationSelectionNotifier(),
);
