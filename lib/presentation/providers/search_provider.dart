import 'package:flutter/material.dart';
import 'dart:async';
import 'package:mumbai_heritage_walk/data/models/tour.dart';
import 'package:mumbai_heritage_walk/data/repositories/tour_repository.dart';
import 'package:mumbai_heritage_walk/data/repositories/tour_repository_impl.dart';

import '../../core/routes/app_routes.dart';

class SearchProvider extends ChangeNotifier {
  List<Tour> _tourResults = [];
  bool _isLoading = false;
  String? _error;

  List<Tour> get tourResults => _tourResults;
  bool get isLoading => _isLoading;
  String? get error => _error;

  TourRepository tourRepository = TourRepositoryImpl();

  Future<void> search(String query) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      List<String>? uuidList = await tourRepository.searchTourUuid(query);
      if (uuidList != null && uuidList.isNotEmpty) {
        List<Tour> allResults = [];

        for (String uuid in uuidList) {
          debugPrint('UUID: $uuid');
          final tours = await tourRepository.fetchTours(uuid) ?? [];
          allResults.addAll(tours);
        }

        _tourResults = allResults;
        debugPrint('Search results: ${_tourResults.map((e) {
          return e.reviews?.ratingAverage;
        })}');
      } else {
        _tourResults = [];
      }
    } catch (e) {
      _tourResults = [];
      _error = 'Exception: $e';
    }
    _isLoading = false;
    notifyListeners();
  }

  void clear() {
    _tourResults = [];
    _isLoading = false;
    _error = null;
    notifyListeners();
  }

  void navigateToDetailScreen(Tour result, BuildContext context) {
    Navigator.pushNamed(
      context,
      AppRoutes.tourDetail,
      arguments: result,
    );
  }
}
