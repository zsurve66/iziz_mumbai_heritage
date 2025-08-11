import 'package:flutter/foundation.dart';
import '../../data/models/tour.dart';
import '../../data/models/stop.dart';

class TourProvider extends ChangeNotifier {
  bool loading = false;
  String? error;
  Tour? tour;
  List<Stop> stops = [];
}
