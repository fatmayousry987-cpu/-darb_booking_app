import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../app_colors.dart';
import '../models/route_args.dart';
import '../models/trip.dart';

class SeatsScreen extends StatefulWidget {
  final SeatsArgs args;

  const SeatsScreen({super.key, required this.args});

  @override
  State<SeatsScreen> createState() => _SeatsScreenState();
}

class _SeatsScreenState extends State<SeatsScreen> {
  final List<int> selected = [];
  String? error;

  Trip get trip => widget.args.trip;

  void toggleSeat(int seat) {
    if (!trip.availableSeats.contains(seat)) return;
    setState(() {
      error = null;
      if (selected.contains(seat)) {
        selected.remove(seat);
      } else if (selected.length < 4) {
        selected.add(seat);
      } else {
        error = tr('error_select_seat');
      }
    });
  }

  void confirmSeats() {
    if (selected.isEmpty) {
      setState(() => error = tr('error_select_seat'));
      return;
    }
    // Send the chosen seats back to the trips screen, which opens passenger details.
    Navigator.pop(context, List<int>.from(selected));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('seat_selection'))),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                tr('front_of_bus'),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: trip.totalSeats,
                itemBuilder: (context, i) {
                  final seat = i + 1;
                  final available = trip.availableSeats.contains(seat);
                  final isSelected = selected.contains(seat);
                  Color color;
                  if (!available) {
                    color = AppColors.seatUnavailable;
                  } else if (isSelected) {
                    color = AppColors.seatSelected;
                  } else {
                    color = AppColors.seatAvailable;
                  }
                  return InkWell(
                    onTap: () => toggleSeat(seat),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        border: Border.all(
                          color: available
                              ? AppColors.seatSelected
                              : AppColors.seatUnavailable,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '$seat',
                          style: TextStyle(
                            color: available && !isSelected
                                ? AppColors.seatText
                                : AppColors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                legend(AppColors.seatAvailable, tr('seat_available')),
                legend(AppColors.seatUnavailable, tr('seat_unavailable')),
                legend(AppColors.seatSelected, tr('seat_selected')),
              ],
            ),
            SizedBox(height: 8),
            if (error != null)
              Text(error!, style: TextStyle(color: AppColors.error)),
            Text('${tr('seats_selected')}: ${selected.length}'),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: confirmSeats,
                child: Text(tr('next')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget legend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: AppColors.seatSelected),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(width: 4),
        Text(label),
      ],
    );
  }
}
