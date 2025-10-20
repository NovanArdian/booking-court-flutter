import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/court.dart';
import 'order_summary.dart';

class PackageDurationPage extends StatefulWidget {
  final Court court;

  const PackageDurationPage({super.key, required this.court});

  @override
  State<PackageDurationPage> createState() => _PackageDurationPageState();
}

class _PackageDurationPageState extends State<PackageDurationPage> {
  final List<Map<String, dynamic>> basePackages = const [
    {
      "duration": "1 Hour",
      "desc": "Perfect for training",
      "multiplier": 1,
    },
    {
      "duration": "2 Hours",
      "desc": "Best value for groups",
      "multiplier": 2,
    },
    {
      "duration": "3 Hours",
      "desc": "Great for tournaments",
      "multiplier": 3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Package Duration",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: basePackages.length,
        itemBuilder: (context, index) {
          final pkg = basePackages[index];
          final price = widget.court.price * pkg["multiplier"];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderSummaryPage(
                    court: widget.court,
                    duration: pkg["duration"],
                    multiplier: pkg["multiplier"],
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.grey.shade300,
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pkg["duration"],
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          pkg["desc"],
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Rp $price",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "per session",
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
     ),
);
}
}
