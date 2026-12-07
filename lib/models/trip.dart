class Trip {
  final String id;
  final String originKey;
  final String destinationKey;
  final DateTime departure;
  final DateTime arrival;
  final int durationMinutes;
  final String busClass;
  final int price;
  final int totalSeats;
  final List<int> availableSeats;

  Trip({
    required this.id,
    required this.originKey,
    required this.destinationKey,
    required this.departure,
    required this.arrival,
    required this.durationMinutes,
    required this.busClass,
    required this.price,
    required this.totalSeats,
    required this.availableSeats,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['trip_id'],
      originKey: json['origin_key'],
      destinationKey: json['destination_key'],
      departure: _cairoTime(json['departure_time']),
      arrival: _cairoTime(json['arrival_time']),
      durationMinutes: json['duration_minutes'],
      busClass: json['bus_class'],
      price: json['price_egp'],
      totalSeats: json['total_seats'],
      availableSeats: List<int>.from(json['available_seats']),
    );
  }

  /// trips.json times are already Cairo local time, e.g. 2026-11-05T06:00:00+02:00.
  /// Keep the wall-clock part as written instead of calling toLocal(), so every
  /// device shows 06:00 whatever its own time zone is.
  static DateTime _cairoTime(String raw) =>
      DateTime.parse(raw.substring(0, 19));
}