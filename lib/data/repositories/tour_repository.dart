import '../models/tour.dart';

abstract class TourRepository {
  Future<List<String>?> searchTourUuid(String query);
  Future<List<Tour>?> fetchTours(String uuid);
}
