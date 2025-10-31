class Flight {
  final int id;
  final String airline;
  final String from;
  final String to;
  final String departure;
  final String arrival;
  final String? details;
  final String? group; // 'main' or 'partial'

  Flight({
    required this.id,
    required this.airline,
    required this.from,
    required this.to,
    required this.departure,
    required this.arrival,
    this.details,
    this.group,
  });

  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      id: json['id'] as int,
      airline: json['airline'] as String,
      from: json['from'] as String,
      to: json['to'] as String,
      departure: json['departure'] as String,
      arrival: json['arrival'] as String,
      details: json['details'] as String?,
      group: json['group'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'airline': airline,
      'from': from,
      'to': to,
      'departure': departure,
      'arrival': arrival,
      if (details != null) 'details': details,
      if (group != null) 'group': group,
    };
  }
}
