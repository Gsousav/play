class Hotel {
  final int id;
  final String hotelName;
  final String type;
  final String address;
  final String checkin;
  final String checkout;
  final String? url;

  Hotel({
    required this.id,
    required this.hotelName,
    required this.type,
    required this.address,
    required this.checkin,
    required this.checkout,
    this.url,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: json['id'] as int,
      hotelName: json['hotelName'] as String,
      type: json['type'] as String,
      address: json['address'] as String,
      checkin: json['checkin'] as String,
      checkout: json['checkout'] as String,
      url: json['url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hotelName': hotelName,
      'type': type,
      'address': address,
      'checkin': checkin,
      'checkout': checkout,
      if (url != null) 'url': url,
    };
  }
}
