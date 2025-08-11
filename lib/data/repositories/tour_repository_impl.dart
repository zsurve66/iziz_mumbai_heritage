import 'package:flutter/material.dart';
import 'package:mumbai_heritage_walk/core/exceptions/app_exceptions.dart';
import 'package:mumbai_heritage_walk/core/services/api_client.dart';
import 'package:mumbai_heritage_walk/data/models/tour.dart';
import 'package:mumbai_heritage_walk/data/repositories/tour_repository.dart';

class TourRepositoryImpl implements TourRepository {
  TourRepositoryImpl();

  @override
  Future<List<String>?> searchTourUuid(String query) async {
    try {
      final responseData = await ApiClient().get(
        '/mtg/objects/search?query=$query&languages=en',
      );

      if (responseData != null) {
        List<String> listOfUUIDs = [];
        for (Map<String, dynamic> data in responseData) {
          if (data['uuid'] != null) {
            listOfUUIDs.add(data['uuid']);
          }
        }
        return listOfUUIDs;
      }
    } catch (e) {
      throw AppException('Failed to fetch tours: $e');
    }
    return null;
  }

  @override
  Future<List<Tour>?> fetchTours(String uuid) async {
    try {
      final responseData = await ApiClient().get(
        '/mtgobjects/$uuid?languages=en',
      );

      if (responseData != null) {
        return (responseData as List).map((e) {
          debugPrint(e.toString());
          return Tour.fromJson(e);
        }).toList();
      }
      return null;
    } catch (e) {
      throw AppException('Failed to fetch tours: $e');
    }
  }
}
