import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MembershipCardScreen(),
    );
  }
}

class MembershipCardScreen extends StatelessWidget {
  const MembershipCardScreen({super.key});

  void _openCpuPage() async {
    final Uri url = Uri.parse('https://www.facebook.com/CentralPhilippineUniversity.CPU');
    if (!await launchUrl(url)) {
      debugPrint('Could not open page');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          'CPU Student Affairs Office',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF002B66),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: SizedBox(
          width: 450,
          height: 450,
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: const BorderSide(color: Color(0xFFF4B41A), width: 2),
            ),
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'CENTRAL PHILIPPINE UNIVERSITY',
                  style: GoogleFonts.montserrat(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF002B66),
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  'Digital Membership Card',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const Divider(height: 25, thickness: 1.5),

                ClipOval(
                  child: Image.asset(
                    'assets/flutter_profile.jpg',
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 15),

                Text(
                  'Trisha B. Jambaro',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF002B66),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'BS Software Engineering',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFFD99B00),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'ID: 26-0000-01',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: _openCpuPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF002B66),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  icon: const Icon(Icons.link),
                  label: Text(
                    'Visit CPU Facebook Page',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      )
    );
  }
}