import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';
import 'trips_screen.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final cities = [
    'cairo',
    'alexandria',
    'luxor',
    'aswan',
    'hurghada',
    'sharm_el_sheikh',
  ];
  String? origin;
  String? destination;
  DateTime? date;
  List<Trip> trips = [];
  String? error;

  @override
  void initState() {
    super.initState();
    loadTrips();
  }

  Future<void> loadTrips() async {
    final data = await rootBundle.loadString('assets/data/trips.json');
    final list = json.decode(data) as List;
    setState(() {
      trips = list.map((t) => Trip.fromJson(t)).toList();
    });
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => date = picked);
    }
  }

  void search() {
    setState(() => error = null);
    if (origin == null || destination == null || date == null) {
      setState(() => error = tr('required_field'));
      return;
    }
    if (origin == destination) {
      setState(() => error = tr('error_same_city'));
      return;
    }
    final results = trips
        .where((t) => t.originKey == origin && t.destinationKey == destination)
        .toList();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TripsScreen(trips: results)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('search_trip')),
        actions: [
          TextButton(
            onPressed: () {
              context.setLocale(
                context.locale.languageCode == 'en'
                    ? Locale('ar')
                    : Locale('en'),
              );
            },
            child: Text(
              tr('language_toggle'),
              style: TextStyle(color: Colors.purple),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              value: origin,
              decoration: InputDecoration(
                labelText: tr('origin'),
                border: OutlineInputBorder(),
              ),
              items: cities
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.tr())))
                  .toList(),
              onChanged: (v) => setState(() => origin = v),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: destination,
              decoration: InputDecoration(
                labelText: tr('destination'),
                border: OutlineInputBorder(),
              ),
              items: cities
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.tr())))
                  .toList(),
              onChanged: (v) => setState(() => destination = v),
            ),
            SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: pickDate,
              icon: Icon(Icons.calendar_today),
              label: Text(
                date == null
                    ? tr('date')
                    : '${date!.year}/${date!.month}/${date!.day}',
              ),
            ),
            if (error != null) ...[
              SizedBox(height: 12),
              Text(error!, style: TextStyle(color: Colors.red)),
            ],
            Spacer(),
            ElevatedButton(
              onPressed: search,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(tr('search_trip'), style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
