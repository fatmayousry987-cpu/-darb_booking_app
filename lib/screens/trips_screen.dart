import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/route_args.dart';
import '../models/trip.dart';
import '../routes.dart';
import '../widgets/trip_card.dart';

class TripsScreen extends StatelessWidget {
  final TripsArgs args;

  const TripsScreen({super.key, required this.args});

  Future<void> _bookTrip(BuildContext context, Trip trip) async {
    // The seats screen returns the chosen seats with Navigator.pop.
    final seats = await Navigator.pushNamed<List<int>>(
      context,
      AppRoutes.seats,
      arguments: SeatsArgs(trip: trip),
    );
    if (seats == null || seats.isEmpty || !context.mounted) return;

    await Navigator.pushNamed(
      context,
      AppRoutes.passenger,
      arguments: PassengerArgs(trip: trip, seats: seats),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trips = args.trips;
    return Scaffold(
      appBar: AppBar(title: Text(tr('available_trips'))),
      body: trips.isEmpty
          ? Center(child: Text(tr('no_trips_found')))
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: trips.length,
              itemBuilder: (context, i) => TripCard(
                trip: trips[i],
                onBook: () => _bookTrip(context, trips[i]),
              ),
            ),
    );
  }
}