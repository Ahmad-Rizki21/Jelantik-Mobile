import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';

class GantiPaketScreen extends StatelessWidget {
  final Paket paket;
  const GantiPaketScreen({super.key, required this.paket});

  // --- WIDGET POPUP YANG DIPERBAIKI ---
  // Method ini membuat dan menampilkan dialog konfirmasi sesuai desain Figma.
  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Mencegah dialog ditutup dengan tap di luar
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0), // Radius lebih besar
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.85, // Lebar responsive
            padding: const EdgeInsets.all(32), // Padding lebih besar
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                // Icon dengan lingkaran background
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF4FF), // Background biru muda
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.info_outline,
                    color: Color(0xFF3B82F6),
                    size: 28,
                  ),
                ),
                const SizedBox(height: 24),
                
                // Teks konfirmasi dengan styling yang diperbaiki
                const Text(
                  'Paketmu akan berhenti dibulan berikutnya dan pembayaran akan di tagihkan sekarang. Apakah kamu melanjutkannya?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF374151), // Warna teks lebih gelap
                    height: 1.6,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 32),
                
                // Tombol "Tidak" - Outline button dengan styling sesuai Figma
                SizedBox(
                  width: double.infinity,
                  height: 56, // Height lebih besar
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Menutup dialog
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF3B82F6),
                      side: const BorderSide(
                        color: Color(0xFF3B82F6), 
                        width: 2, // Border lebih tebal
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20), // Radius lebih besar
                      ),
                      backgroundColor: Colors.white,
                    ),
                    child: const Text(
                      'Tidak',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16), // Spacing lebih besar
                
                // Tombol "Setuju" - Filled button dengan styling sesuai Figma
                SizedBox(
                  width: double.infinity,
                  height: 56, // Height lebih besar
                  child: ElevatedButton(
                    onPressed: () {
                      // Logika ketika user setuju
                      Navigator.of(context).pop(); // Menutup dialog
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text(
                            'Permintaan ganti paket diproses!',
                            style: TextStyle(color: Colors.white),
                          ),
                          backgroundColor: const Color(0xFF10B981), // Warna hijau sukses
                          duration: const Duration(seconds: 3),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20), // Radius lebih besar
                      ),
                    ),
                    child: const Text(
                      'Setuju',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      // FIX: Menghilangkan bottomNavigationBar
      body: Stack(
        children: [
          // Background image from asset
          Positioned(
            top: 0,
            left: -2,
            right: -1,
            child: Image.asset(
              'assets/images/Rectangle 2800.png',
              // height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Scrollable main content
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              _buildWhiteCardContent(context), // Pass context for the button
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      expandedHeight: 205,
      elevation: 0,
      pinned: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.of(context).pop(),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: _buildHeaderContent(),
        titlePadding: EdgeInsets.zero,
        centerTitle: true,
      ),
    );
  }

  Widget _buildHeaderContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 30),
          Text(
            paket.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Up To ${paket.speed}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(51),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withAlpha(77)),
            ),
            child: const Text(
              'Langganan',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhiteCardContent(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        padding: const EdgeInsets.only(bottom: 40),
        decoration: const BoxDecoration(
          color: Color(0xFFF9FAFB),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              _buildInfoRow('Masa Aktif', paket.activePeriod),
              const SizedBox(height: 16),
              _buildInfoRow('Internet', paket.speed),
              const SizedBox(height: 24),
              const Text(
                'Informasi tambahan:',
                style: TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              DefaultTabController(
                length: 2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const TabBar(
                      tabs: [
                        Tab(text: 'Deskripsi'),
                        Tab(text: 'Syarat & Ketentuan'),
                      ],
                      labelColor: Color(0xFF3B82F6),
                      unselectedLabelColor: Color.fromARGB(255, 0, 0, 0),
                      indicatorColor: Color(0xFF3B82F6),
                      indicatorWeight: 2,
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      unselectedLabelStyle: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 60,
                      child: TabBarView(
                        children: [
                          SingleChildScrollView(
                            child: Text(
                              paket.description,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF666666),
                                height: 1.5,
                              ),
                            ),
                          ),
                          const SingleChildScrollView(
                            child: Text(
                              'Syarat & Ketentuan akan ditampilkan di sini. Pastikan untuk membaca semua syarat dan ketentuan dengan saksama sebelum melanjutkan proses penggantian paket.',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF666666),
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 180),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  // FIX: onPressed sekarang memanggil dialog
                  onPressed: () {
                    _showConfirmationDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82F6),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Ganti Paket',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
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

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF666666),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}