import 'flight.dart';
import 'hotel.dart';
import 'itinerary_stop.dart';

class TripData {
  final List<Flight> flights;
  final List<Hotel> hotels;
  final List<ItineraryStop> itinerary;

  TripData({
    required this.flights,
    required this.hotels,
    required this.itinerary,
  });

  factory TripData.fromJson(Map<String, dynamic> json) {
    return TripData(
      flights:
          (json['flights'] as List<dynamic>?)
              ?.map((flight) => Flight.fromJson(flight as Map<String, dynamic>))
              .toList() ??
          [],
      hotels:
          (json['hotels'] as List<dynamic>?)
              ?.map((hotel) => Hotel.fromJson(hotel as Map<String, dynamic>))
              .toList() ??
          [],
      itinerary:
          (json['itinerary'] as List<dynamic>?)
              ?.map(
                (stop) => ItineraryStop.fromJson(stop as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flights': flights.map((flight) => flight.toJson()).toList(),
      'hotels': hotels.map((hotel) => hotel.toJson()).toList(),
      'itinerary': itinerary.map((stop) => stop.toJson()).toList(),
    };
  }

  // Helper method to get main flights (non-partial)
  List<Flight> get mainFlights {
    return flights.where((flight) => flight.group != 'partial').toList();
  }

  // Helper method to get partial flights
  List<Flight> get partialFlights {
    return flights.where((flight) => flight.group == 'partial').toList();
  }
}
