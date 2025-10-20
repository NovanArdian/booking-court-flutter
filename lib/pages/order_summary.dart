import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/court.dart';
import 'payment_method.dart'; // ✅ pastikan path sesuai

class OrderSummaryPage extends StatefulWidget {
  final Court court;
  final String duration;
  final int multiplier;

  const OrderSummaryPage({
    super.key,
    required this.court,
    required this.duration,
    required this.multiplier,
  });

  @override
  State<OrderSummaryPage> createState() => _OrderSummaryPageState();
}

class _OrderSummaryPageState extends State<OrderSummaryPage> {
  @override
  Widget build(BuildContext context) {
    final pricePerHour = widget.court.price;
    final subtotal = pricePerHour * widget.multiplier;
    final serviceFee = 5000;
    final total = subtotal + serviceFee;

    // format tanggal
    final now = DateTime.now();
    final formattedDate = DateFormat("MMM d").format(now);
    final formattedText = "Today, $formattedDate";

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          "Order Summary",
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Card utama
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(159, 233, 232, 232),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  // Nama court
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.court.name,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Image.asset("assets/images/location.png",
                          width: 24, height: 24),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Jalan Cibalok, Blok 31b",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.grey[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 45),

               
                  _buildInfoRowWithIcon(
                    "assets/images/date.png",
                    "Date",
                    formattedText,
                  ),
                  Divider(height: 24, thickness: 1.5, color: Colors.black87),
                  const SizedBox(height: 15),

                  
                  _buildInfoRowWithIcon(
                    "assets/images/duraction.png",
                    "Duration",
                    widget.duration,
                  ),
                  const SizedBox(height: 15),
                  Divider(height: 24, thickness: 1.5, color: Colors.black87),
                  const SizedBox(height: 15),

                  // 🔹 Price per hour
                  _buildInfoRowWithIcon(
                    "assets/images/price.png",
                    "Price per Hour",
                    "Rp $pricePerHour",
                  ),

                  const SizedBox(height: 55),

                  // 🔹 Subtotal
                  _buildPriceRow(
                    "Subtotal (${widget.duration})",
                    "Rp $subtotal",
                    isGrey: true,
                  ),
                  const SizedBox(height: 8),

                  // 🔹 Service Fee
                  _buildPriceRow("Service Fee", "Rp $serviceFee", isGrey: true),
                  const SizedBox(height: 25),

                  // 🔹 Total
                  _buildPriceRow("Total", "Rp $total",
                      isBold: true, isBlack: true),
                ],
              ),
            ),

            const SizedBox(height: 20), // 🔹 jarak antara card atas & policy

            // 🔹 Booking Policy Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(159, 233, 232, 232),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    "assets/images/i.png", 
                    width: 20,
                    height: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Booking Policy",
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Free cancellation up to 5 hours before your booking time. Equipment rental available on-site.",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  final subtotal = pricePerHour * widget.multiplier;
                  final serviceFee = 5000;
                  final total = subtotal + serviceFee;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentMethodPage(
                        court: widget.court,
                        duration: widget.duration,
                        totalPrice: total,
                      ),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Choose Payment Method",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Image.asset(
                      "assets/images/arrow.png",
                      width: 18,
                      height: 18,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildInfoRowWithIcon(String iconPath, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(iconPath, width: 28, height: 28),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  // 🔹 Reusable row untuk harga/subtotal/total
  Widget _buildPriceRow(String label, String value,
      {bool isGrey = false, bool isBold = false, bool isBlack = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            color: isGrey ? Colors.grey[600] : Colors.black87,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: isBold ? 18 : 16,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: isBlack
                ? Colors.black
                : (isGrey ? Colors.grey[600] : Colors.black87),
          ),
        ),
      ],
    );
  }
}
