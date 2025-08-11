import 'package:flutter/material.dart';
import 'package:mumbai_heritage_walk/data/models/tour.dart';
import 'package:mumbai_heritage_walk/presentation/screens/search_screen.dart';
import 'package:mumbai_heritage_walk/presentation/screens/tour_detail_screen.dart';

class AppRoutes {
  static const searchTour = '/';
  static const tourListing = '/tourListing';
  static const tourDetail = '/tourDetail';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case searchTour:
        return MaterialPageRoute(
          builder: (_) => const SearchScreen(),
        );
      case AppRoutes.tourDetail:
        final tour = settings.arguments as Tour;
        return MaterialPageRoute(
          builder: (_) => TourDetailsScreen(tour: tour),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('404 - Route not found'),
            ),
          ),
        );
    }
  }
}
