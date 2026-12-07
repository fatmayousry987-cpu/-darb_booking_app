import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../app_colors.dart';
import '../models/route_args.dart';
import '../routes.dart';
import '../utils/validators.dart';

class PassengerScreen extends StatefulWidget {
  final PassengerArgs args;

  const PassengerScreen({super.key, required this.args});

  @override
  State<PassengerScreen> createState() => _PassengerScreenState();
}

class _PassengerScreenState extends State<PassengerScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  bool termsAccepted = false;
  bool termsError = false;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void confirm() {
    setState(() => termsError = !termsAccepted);
    if (!formKey.currentState!.validate() || !termsAccepted) return;
    Navigator.pushNamed(
      context,
      AppRoutes.summary,
      arguments: SummaryArgs(
        trip: widget.args.trip,
        seats: widget.args.seats,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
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
                  if (value == null || value.trim().isEmpty) {
                    return tr('required_field');
                  }
                  if (!Validators.isValidName(value)) {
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
                  if (value == null || value.trim().isEmpty) {
                    return tr('required_field');
                  }
                  if (!Validators.isValidPhone(value)) {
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
                  if (value == null || value.trim().isEmpty) {
                    return tr('required_field');
                  }
                  if (!Validators.isValidEmail(value)) {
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
                    style: TextStyle(color: AppColors.error),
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