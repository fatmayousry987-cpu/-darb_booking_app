import 'package:flutter_test/flutter_test.dart';
import 'package:darb_booking/models/trip.dart';

Trip sampleTrip() {
  return Trip.fromJson({
    'trip_id': 'DRB-001',
    'origin_key': 'cairo',
    'destination_key': 'alexandria',
    'departure_time': '2026-11-05T06:00:00+02:00',
    'arrival_time': '2026-11-05T09:00:00+02:00',
    'duration_minutes': 180,
    'bus_class': 'economy',
    'price_egp': 260,
    'total_seats': 49,
    'available_seats': [2, 8, 14],
  });
}

void main() {
  group('Trip times', () {
    test('departure shows Cairo time 06:00, not 04:00 UTC', () {
      final trip = sampleTrip();
      expect(trip.departure.hour, 6);
      expect(trip.departure.minute, 0);
    });

    test('arrival shows Cairo time 09:00', () {
      expect(sampleTrip().arrival.hour, 9);
    });

    test('times are not kept in UTC', () {
      final trip = sampleTrip();
      expect(trip.departure.isUtc, isFalse);
      expect(trip.arrival.isUtc, isFalse);
    });
  });

  test('fields are mapped from json', () {
    final trip = sampleTrip();
    expect(trip.id, 'DRB-001');
    expect(trip.originKey, 'cairo');
    expect(trip.destinationKey, 'alexandria');
    expect(trip.price, 260);
    expect(trip.availableSeats, [2, 8, 14]);
  });
}