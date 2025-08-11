import 'package:mumbai_heritage_walk/data/models/tour.dart';

class Validators {
  static bool checkIfAudioAvailable(Tour tour) {
    return tour.contentProvider?.uuid != null &&
        tour.content.firstOrNull?.audio.firstOrNull?.uuid != null;
  }
}
