class Activity {
  final String period; // 'mañana', 'tarde', 'noche'
  final String description;

  Activity({required this.period, required this.description});

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      period: json['period'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'period': period, 'description': description};
  }
}
