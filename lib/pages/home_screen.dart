import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/court.dart';
import 'detail_page.dart';
import 'package_duration.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Court> courts = [
    Court(
      name: "Futsal Court A",
      type: "Indoor • Air Conditioned",
      rating: 4.8,
      price: 50000,
      imageUrl: "assets/images/futsal.png",
      description: "Lapangan futsal indoor ber-AC, nyaman untuk latihan & turnamen kecil.",
    ),
    Court(
      name: "Basketball Court B",
      type: "Outdoor • Premium Floor",
      rating: 4.7,
      price: 75000,
      imageUrl: "assets/images/basket.png",
      description: "Lapangan basket outdoor dengan lantai premium, cocok untuk kompetisi.",
    ),
    Court(
      name: "Badminton Court C",
      type: "Indoor • Wooden Floor",
      rating: 4.9,
      price: 45000,
      imageUrl: "assets/images/badminton.png",
      description: "Lapangan bulutangkis dengan lantai kayu standar internasional.",
    ),
    Court(
      name: "Tennis Court D",
      type: "Outdoor • Hard Surface",
      rating: 4.6,
      price: 80000,
      imageUrl: "assets/images/tennis.png",
      description: "Lapangan tenis outdoor dengan permukaan keras, cocok untuk turnamen.",
    ),
    Court(
      name: "Volleyball Court E",
      type: "Indoor • Synthetic Floor",
      rating: 4.5,
      price: 60000,
      imageUrl: "assets/images/volley.png",
      description: "Lapangan voli indoor dengan lantai sintetis, nyaman untuk latihan tim.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sports Courts",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true, 
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: courts.length,
        itemBuilder: (context, index) {
          final court = courts[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailPage(court: court)),
              );
            },
            child: Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    court.imageUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              court.name,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 18),
                                const SizedBox(width: 4),
                                Text(
                                  court.rating.toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),

                        Text(
                          court.type,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 8),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Rp ${court.price.toString()}/hour",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black87,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 10,
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PackageDurationPage(court: court),
                                  ),
                                );
                              },
                              child: Text(
                                "Select",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white, 
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
     ),
);
}
}
