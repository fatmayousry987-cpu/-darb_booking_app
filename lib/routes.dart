import 'package:flutter/material.dart';

import 'models/route_args.dart';
import 'screens/passenger_screen.dart';
import 'screens/search_screen.dart';
import 'screens/seats_screen.dart';
import 'screens/summary_screen.dart';
import 'screens/trips_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const search = '/';
  static const trips = '/trips';
  static const seats = '/seats';
  static const passenger = '/passenger';
  static const summary = '/summary';

  static Route<dynamic>? generate(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case search:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => SearchScreen(),
        );
      case trips:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => TripsScreen(args: args as TripsArgs),
        );
      case seats:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => SeatsScreen(args: args as SeatsArgs),
        );
      case passenger:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => PassengerScreen(args: args as PassengerArgs),
        );
      case summary:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => SummaryScreen(args: args as SummaryArgs),
        );
      default:
        return null;
    }
  }
}