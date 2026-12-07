import 'trip.dart';

class TripsArgs {
  final List<Trip> trips;
  const TripsArgs({required this.trips});
}

class SeatsArgs {
  final Trip trip;
  const SeatsArgs({required this.trip});
}

class PassengerArgs {
  final Trip trip;
  final List<int> seats;
  const PassengerArgs({required this.trip, required this.seats});
}

class SummaryArgs {
  final Trip trip;
  final List<int> seats;
  final String name;
  final String phone;
  final String email;
  const SummaryArgs({
    required this.trip,
    required this.seats,
    required this.name,
    required this.phone,
    required this.email,
  });
}