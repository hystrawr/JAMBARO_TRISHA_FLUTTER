import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: 340, 
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: const BorderSide(color: Color(0xFFF4B41A), width: 2), 
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Text(
                      'CENTRAL PHILIPPINE UNIVERSITY',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF002B66),
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      'Digital Membership Card',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                    const Divider(height: 20, thickness: 1.5),

                    Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFF4B41A), 
                      ),
                      padding: const EdgeInsets.all(4),
                      child: ClipOval(
                        child: Container(
                          width: 100,
                          height: 100,
                          color: const Color(0xFF002B66),
                          child: CachedNetworkImage(
                            imageUrl: 'https://cdn-icons-png.flaticon.com/512/1077/1077114.png',
                            fit: BoxFit.cover,
                            color: Colors.white, 
                            colorBlendMode: BlendMode.srcIn,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ),
                            errorWidget: (context, url, error) => const Icon(
                              Icons.person_outline,
                              color: Colors.white,
                              size: 60,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    Text(
                      'Trisha B. Jambaro',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF002B66),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'BS Software Engineering',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: const Color(0xFFD99B00), 
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'ID: 26-0000-01',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 16),

                    ElevatedButton.icon(
                      onPressed: _openCpuPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF002B66),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      icon: const Icon(Icons.link, size: 18),
                      label: Text(
                        'Visit CPU Facebook Page',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}