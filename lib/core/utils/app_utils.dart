import 'package:mumbai_heritage_walk/data/models/tour.dart';

class AppUtils {
  static String getAudioURL(Tour tour) {
    return 'https://media.izi.travel/${tour.contentProvider?.uuid}/${tour.content.firstOrNull?.audio.firstOrNull?.uuid}.m4a';
  }

  static String getImageUrl(Tour tour) {
    return 'https://media.izi.travel/${tour.contentProvider?.uuid}/${tour.content.firstOrNull?.images.firstOrNull?.uuid}_800x600.jpg';
  }
}
