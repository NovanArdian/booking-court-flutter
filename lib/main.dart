import 'package:flutter/material.dart';
import 'pages/landing_page.dart';

void main() {
  runApp(const BookingCourtApp());
}

class BookingCourtApp extends StatefulWidget {
  const BookingCourtApp({super.key});

  @override
  State<BookingCourtApp> createState() => _BookingCourtAppState();
}

class _BookingCourtAppState extends State<BookingCourtApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Court Booking",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LandingPage(),
    );
  }
}
