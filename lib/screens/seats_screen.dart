import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../models/trip.dart';
import 'passenger_screen.dart';

class SeatsScreen extends StatefulWidget {
  final Trip trip;

  SeatsScreen({required this.trip});

  @override
  _SeatsScreenState createState() => _SeatsScreenState();
}

class _SeatsScreenState extends State<SeatsScreen> {
  List<int> selected = [];
  String? error;

  void toggleSeat(int seat) {
    if (!widget.trip.availableSeats.contains(seat)) return;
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
              child: Text(tr('front_of_bus'), style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 8),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: widget.trip.totalSeats,
                itemBuilder: (context, i) {
                  final seat = i + 1;
                  final available = widget.trip.availableSeats.contains(seat);
                  final isSelected = selected.contains(seat);
                  Color color;
                  if (!available) {
                    color = Colors.grey;
                  } else if (isSelected) {
                    color = Colors.teal;
                  } else {
                    color = Colors.white;
                  }
                  return InkWell(
                    onTap: () => toggleSeat(seat),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        border: Border.all(
                            color: available ? Colors.teal : Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '$seat',
                          style: TextStyle(
                            color: available && !isSelected
                                ? Colors.black
                                : Colors.white,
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
                legend(Colors.white, tr('seat_available')),
                legend(Colors.grey, tr('seat_unavailable')),
                legend(Colors.teal, tr('seat_selected')),
              ],
            ),
            SizedBox(height: 8),
            if (error != null) Text(error!, style: TextStyle(color: Colors.red)),
            Text('${tr('seats_selected')}: ${selected.length}'),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (selected.isEmpty) {
                    setState(() => error = tr('error_select_seat'));
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PassengerScreen(
                          trip: widget.trip, seats: selected),
                    ), );
                },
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
            border: Border.all(color: Colors.teal),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(width: 4),
        Text(label),
      ],
    );
  }
}