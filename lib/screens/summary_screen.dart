import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';

class SummaryScreen extends StatelessWidget {
  final Trip trip;
  final List<int> seats;
  final String name;
  final String phone;
  final String email;

  SummaryScreen({
    required this.trip,
    required this.seats,
    required this.name,
    required this.phone,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    final total = trip.price * seats.length;
    final ticketNumber = 'DRB-${trip.id}-${seats.join('-')}';
    return Scaffold(
      appBar: AppBar(title: Text(tr('booking_summary'))),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 64),
                  SizedBox(height: 8),
                  Text(
                    tr('success'),
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('${tr('ticket_number')}: $ticketNumber'),
                ],
              ),
            ),
            SizedBox(height: 24),
            Text(
              tr('trip_details'),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('${trip.originKey.tr()} - ${trip.destinationKey.tr()}'),
            Text(
              '${tr('departure_time')}: ${DateFormat.yMMMd(context.locale.toString()).add_jm().format(trip.departure)}',
            ),
            Text('${tr('bus_class')}: ${trip.busClass.tr()}'),
            Text('${tr('seats_selected')}: ${seats.join(', ')}'),
            Divider(height: 32),
            Text(
              tr('passenger_details'),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('${tr('name')}: $name'),
            Text('${tr('phone')}: $phone'),
            Text('${tr('email')}: $email'),
            Divider(height: 32),
            Text(
              '${tr('total_amount')}: $total ${tr('currency')}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    Navigator.popUntil(context, (route) => route.isFirst),
                child: Text(tr('back')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
