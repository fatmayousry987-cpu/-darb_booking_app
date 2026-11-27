import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';
import '../widgets/trip_card.dart';

class TripsScreen extends StatelessWidget {
  final List<Trip> trips;

  TripsScreen({required this.trips});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('available_trips'))),
      body: trips.isEmpty
          ? Center(child: Text(tr('no_trips_found')))
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: trips.length,
              itemBuilder: (context, i) => TripCard(trip: trips[i]),
            ),
    );
  }
}
