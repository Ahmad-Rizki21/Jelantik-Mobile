import 'package:flutter/material.dart';
// Import halaman baru yang sudah dibuat
import 'package:flutter_application_1/screens/ganti_paket_screen.dart'; 
// Import widget navigasi kustom Anda
import 'package:flutter_application_1/widgets/custom_bottom_navigation.dart'; 
// Import MainScreen untuk navigasi kembali
import 'package:flutter_application_1/screens/main_screen.dart'; 
// Import model Paket
import 'package:flutter_application_1/models/paket_model.dart';

class PaketSayaScreen extends StatefulWidget {
  const PaketSayaScreen({super.key});

  @override
  State<PaketSayaScreen> createState() => _PaketSayaScreenState();
}

class _PaketSayaScreenState extends State<PaketSayaScreen> {
  final int _bottomNavIndex = 0;

  // Data paket yang sedang aktif (bisa dari API atau database)
  late Paket currentPaket;

  @override
  void initState() {
    super.initState();

    // Inisialisasi data paket aktif (contoh data dummy)
    currentPaket = Paket(
      title: 'Speed',
      speed: '10 Mbps',
      activePeriod: 'Berlangganan',
      price: 'Rp 150.000 /bulan',
      description: 'Paket Internet Speed dengan kecepatan 10 Mbps. Cocok untuk kebutuhan browsing dan streaming.',
    );
  }
  
  void _onItemTapped(int index) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const MainScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 37, 120, 253),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Paket Saya',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: _buildAktifTab(),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: _bottomNavIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  
  // Widget untuk membangun konten paket aktif
  Widget _buildAktifTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: InkWell(
        onTap: () {
          // Navigasi ke halaman ganti paket saat kartu di-tap
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GantiPaketScreen(paket: currentPaket),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    currentPaket.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'AKTIF',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.speed,
                          color: Color(0xFF3B82F6),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          currentPaket.speed,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          color: Color(0xFF10B981),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          currentPaket.activePeriod,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.attach_money,
                          color: Color(0xFFF59E0B),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          currentPaket.price,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF3B82F6), width: 1),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.touch_app,
                      color: Color(0xFF3B82F6),
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Tap untuk mengganti paket',
                      style: TextStyle(
                        color: Color(0xFF3B82F6),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}