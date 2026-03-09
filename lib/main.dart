import 'package:flutter/material.dart';

void main() {
  runApp(const DigitalNameCardApp());
}

class DigitalNameCardApp extends StatelessWidget {
  const DigitalNameCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NameCardPage(),
    );
  }
}

class NameCardPage extends StatelessWidget {
  const NameCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Menggunakan warna background abu-abu terang
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ConstrainedBox(
              // Menjaga agar card tidak terlalu lebar di layar besar (Desktop/Web)
              constraints: const BoxConstraints(maxWidth: 400),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        // Header dekoratif
                        Container(
                          height: 120,
                          decoration: const BoxDecoration(
                            color: Colors.blueAccent,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                        ),
                        // Foto Profil
                        const Positioned(
                          top: 60,
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 55,
                              backgroundImage: NetworkImage(
                                  'https://via.placeholder.com/150'), // Ganti dengan URL foto Anda
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 70),
                    // Informasi Nama & Role
                    const Text(
                      'Fatimatus Zahroh',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const Text(
                      'Fullstack Developer / UI Designer',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      child: Divider(),
                    ),
                    // Tombol Aksi / Media Sosial
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildSocialButton(Icons.email, "Email"),
                          _buildSocialButton(Icons.language, "Web"),
                          _buildSocialButton(Icons.share, "Share"),
                        ],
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

  // Helper widget untuk tombol sosial
  Widget _buildSocialButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blueAccent.withOpacity(0.1),
          child: Icon(icon, color: Colors.blueAccent),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}