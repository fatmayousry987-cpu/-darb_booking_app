import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';
import '../screens/seats_screen.dart';

class TripCard extends StatelessWidget {
  final Trip trip;

  TripCard({required this.trip});

  String formatDuration(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return '$h${tr('hours_short')} $m${tr('minutes_short')}';
  }

  @override
  Widget build(BuildContext context) {
    final soldOut = trip.availableSeats.isEmpty;
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${trip.originKey.tr()} - ${trip.destinationKey.tr()}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${tr('departure_time')}: ${DateFormat.jm(context.locale.toString()).format(trip.departure)}',
                  ),
                ),
                Expanded(
                  child: Text(
                    '${tr('arrival_time')}: ${DateFormat.jm(context.locale.toString()).format(trip.arrival)}',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            Text('${tr('duration')}: ${formatDuration(trip.durationMinutes)}'),
            Text('${tr('bus_class')}: ${trip.busClass.tr()}'),
            Text('${tr('price')}: ${trip.price} ${tr('currency')}'),
            SizedBox(height: 4),
            soldOut
                ? Text(tr('sold_out'), style: TextStyle(color: Colors.red))
                : Text(
                    '${tr('remaining_seats')}: ${trip.availableSeats.length}',
                  ),
            SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: ElevatedButton(
                onPressed: soldOut
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SeatsScreen(trip: trip),
                          ),
                        );
                      },
                child: Text(tr('book_now')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
