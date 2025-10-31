import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../models/trip_data.dart';

class TripDataService {
  static const String _assetPath = 'assets/tripData.json';

  /// Load trip data from the bundled JSON asset
  static Future<TripData> loadTripData() async {
    try {
      // Load the JSON file from assets
      final String jsonString = await rootBundle.loadString(_assetPath);

      // Parse the JSON
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      // Convert to TripData model
      return TripData.fromJson(jsonData);
    } catch (e) {
      // Return empty data on error
      debugPrint('Error loading trip data: $e');
      return TripData(flights: [], hotels: [], itinerary: []);
    }
  }

  /// Validate trip data structure
  static bool validateTripData(TripData data) {
    // Basic validation - check if essential data exists
    if (data.flights.isEmpty && data.hotels.isEmpty && data.itinerary.isEmpty) {
      return false;
    }

    // Validate flights have required fields
    for (final flight in data.flights) {
      if (flight.airline.isEmpty || flight.from.isEmpty || flight.to.isEmpty) {
        return false;
      }
    }

    return true;
  }
}
