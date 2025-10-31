import 'activity.dart';

class ItineraryDay {
  final String date; // Format: "2025-11-02"
  final List<Activity> activities;

  ItineraryDay({required this.date, required this.activities});

  factory ItineraryDay.fromJson(Map<String, dynamic> json) {
    return ItineraryDay(
      date: json['date'] as String,
      activities:
          (json['activities'] as List<dynamic>?)
              ?.map(
                (activity) =>
                    Activity.fromJson(activity as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'activities': activities.map((activity) => activity.toJson()).toList(),
    };
  }
}
