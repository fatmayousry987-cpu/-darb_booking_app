import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../app_colors.dart';
import '../models/route_args.dart';

class SummaryScreen extends StatefulWidget {
  final SummaryArgs args;

  const SummaryScreen({super.key, required this.args});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  bool confirmed = false;

  void _confirm() => setState(() => confirmed = true);

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final trip = args.trip;
    final total = trip.price * args.seats.length;
    final ticketNumber = 'DRB-${trip.id}-${args.seats.join('-')}';
    final buttonFullWidth = MediaQuery.sizeOf(context).width - 32;

    return Scaffold(
      appBar: AppBar(title: Text(tr('booking_summary'))),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (confirmed) ...[
              Center(
                child: Column(
                  children: [
                    Icon(Icons.check_circle, color: AppColors.success, size: 64),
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
            ],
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
            Text('${tr('seats_selected')}: ${args.seats.join(', ')}'),
            Divider(height: 32),
            Text(
              tr('passenger_details'),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('${tr('name')}: ${args.name}'),
            Text('${tr('phone')}: ${args.phone}'),
            Text('${tr('email')}: ${args.email}'),
            Divider(height: 32),
            Text(
              '${tr('total_amount')}: $total ${tr('currency')}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 24),
            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
                width: confirmed ? 220 : buttonFullWidth,
                height: 52,
                decoration: BoxDecoration(
                  color: confirmed ? AppColors.success : AppColors.primary,
                  borderRadius: BorderRadius.circular(confirmed ? 26 : 12),
                ),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: confirmed ? null : _confirm,
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (confirmed)
                          Icon(Icons.check, color: AppColors.onPrimary),
                        if (confirmed) SizedBox(width: 8),
                        Text(
                          confirmed ? tr('success') : tr('confirm_booking'),
                          style: TextStyle(
                            color: AppColors.onPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: Text(tr('back')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}