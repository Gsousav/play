import 'itinerary_day.dart';

class ItineraryStop {
  final String city;
  final String dates; // e.g., "Nov 2 – Nov 4"
  final List<ItineraryDay> days;

  ItineraryStop({required this.city, required this.dates, required this.days});

  factory ItineraryStop.fromJson(Map<String, dynamic> json) {
    return ItineraryStop(
      city: json['city'] as String,
      dates: json['dates'] as String,
      days:
          (json['days'] as List<dynamic>?)
              ?.map((day) => ItineraryDay.fromJson(day as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'dates': dates,
      'days': days.map((day) => day.toJson()).toList(),
    };
  }
}
