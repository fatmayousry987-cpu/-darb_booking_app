import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../app_colors.dart';
import '../models/trip.dart';

class TripCard extends StatelessWidget {
  final Trip trip;
  final VoidCallback onBook;

  const TripCard({super.key, required this.trip, required this.onBook});

  String formatDuration(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return '$h${tr('hours_short')} $m${tr('minutes_short')}';
  }

  @override
  Widget build(BuildContext context) {
    final soldOut = trip.availableSeats.isEmpty;
    final locale = context.locale.toString();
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
                    '${tr('departure_time')}: ${DateFormat.jm(locale).format(trip.departure)}',
                  ),
                ),
                Expanded(
                  child: Text(
                    '${tr('arrival_time')}: ${DateFormat.jm(locale).format(trip.arrival)}',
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
                ? Text(tr('sold_out'), style: TextStyle(color: AppColors.error))
                : Text(
                    '${tr('remaining_seats')}: ${trip.availableSeats.length}',
                  ),
            SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: ElevatedButton(
                onPressed: soldOut ? null : onBook,
                child: Text(tr('book_now')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}