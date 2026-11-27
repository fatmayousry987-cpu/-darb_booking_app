import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';
import 'summary_screen.dart';

class PassengerScreen extends StatefulWidget {
  final Trip trip;
  final List<int> seats;

  PassengerScreen({required this.trip, required this.seats});

  @override
  _PassengerScreenState createState() => _PassengerScreenState();
}

class _PassengerScreenState extends State<PassengerScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  bool termsAccepted = false;
  bool termsError = false;

  final nameRegex = RegExp(r'^[a-zA-Zء-ي\s]{3,}$');
  final phoneRegex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  void confirm() {
    setState(() => termsError = !termsAccepted);
    if (!formKey.currentState!.validate() || !termsAccepted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SummaryScreen(
          trip: widget.trip,
          seats: widget.seats,
          name: nameController.text,
          phone: phoneController.text,
          email: emailController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('passenger_details'))),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: tr('name'),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return tr('required_field');
                  }
                  if (!nameRegex.hasMatch(value)) {
                    return tr('error_invalid_name');
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: tr('phone'),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return tr('required_field');
                  }
                  if (!phoneRegex.hasMatch(value)) {
                    return tr('error_invalid_phone');
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: tr('email'),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return tr('required_field');
                  }
                  if (!emailRegex.hasMatch(value)) {
                    return tr('error_invalid_email');
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),
              CheckboxListTile(
                value: termsAccepted,
                onChanged: (v) => setState(() {
                  termsAccepted = v!;
                  termsError = false;
                }),
                title: Text(tr('terms_conditions')),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              if (termsError)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    tr('required_field'),
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: confirm,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      tr('confirm_booking'),
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
