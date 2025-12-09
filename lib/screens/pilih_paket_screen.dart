import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart' as model; // Menggunakan alias untuk menghindari konflik nama
import 'package:flutter_application_1/screens/detail_paket_screen.dart';
import 'package:flutter_application_1/services/cart_manager.dart';

// Model lokal untuk data paket di halaman ini
class Paket {
  final String nama;
  final String kecepatan;
  final String harga;
  final bool isPromo;

  Paket({
    required this.nama,
    required this.kecepatan,
    required this.harga,
    this.isPromo = false,
  });
}

class PilihPaketScreen extends StatefulWidget {
  const PilihPaketScreen({super.key});

  @override
  State<PilihPaketScreen> createState() => _PilihPaketScreenState();
}

class _PilihPaketScreenState extends State<PilihPaketScreen> {
  final int _bottomNavIndex = 0;

  // Enhanced data paket internet untuk home users (max 50 Mbps)
  final List<Paket> _internetPaket = [
    Paket(
      nama: 'Basic Light',
      kecepatan: '10 Mbps',
      harga: 'Rp 166,500* / Bulan',
      isPromo: true,
    ),
    Paket(
      nama: 'Family Speed',
      kecepatan: '20 Mbps',
      harga: 'Rp 231,990* / Bulan',
      isPromo: true,
    ),
    Paket(
      nama: 'Pro Boost',
      kecepatan: '30 Mbps',
      harga: 'Rp 276,390* / Bulan',
    ),
    Paket(
      nama: 'Ultra Fast',
      kecepatan: '50 Mbps',
      harga: 'Rp 321,789* / Bulan',
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  // NOTE: Bottom Nav Bar biasanya dikelola oleh screen utama (induk)
  // untuk menghindari duplikasi seperti yang terjadi sebelumnya.
  void _onItemTapped(int index) {
    if (index != _bottomNavIndex) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  BottomNavigationBarItem _buildNavItem(String iconPath, String label, int index) {
    final bool isSelected = _bottomNavIndex == index;
    final Color color = isSelected ? const Color(0xFF3B82F6) : Colors.grey;

    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(bottom: 4.0),
        child: ImageIcon(
          AssetImage(iconPath),
          color: color,
        ),
      ),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF), // Same as other screens
      appBar: AppBar(
        title: const Text(
          'Pilih Paket Internet',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFFF0F3FF),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFF3B82F6), const Color(0xFF2563EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF3B82F6).withAlpha((255 * 0.3).round()),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.flash_on,
                  color: Colors.white,
                  size: 32,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Paket Internet Rumah',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Internet stabil dan cepat untuk kebutuhan rumah tangga',
                  style: TextStyle(
                    color: Colors.white.withAlpha((255 * 0.9).round()),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Paket List
          Expanded(
            child: _buildEnhancedPaketList(),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Colors.grey.shade200, width: 1.0),
          ),
        ),
        child: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            _buildNavItem('assets/images/Home.png', 'Home', 0),
            _buildNavItem('assets/images/History.png', 'History', 1),
            _buildNavItem('assets/images/Pesan.png', 'Pesan', 2),
            _buildNavItem('assets/images/Settings.png', 'Settings', 3),
          ],
          currentIndex: _bottomNavIndex,
          onTap: _onItemTapped,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedItemColor: const Color(0xFF3B82F6),
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildEnhancedPaketList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
      itemCount: _internetPaket.length,
      itemBuilder: (context, index) {
        final paket = _internetPaket[index];
        return _EnhancedPaketCard(paket: paket, index: index);
      },
    );
  }
}

class _PaketCard extends StatefulWidget {
  const _PaketCard({required this.paket});

  final Paket paket;

  @override
  State<_PaketCard> createState() => _PaketCardState();
}

class _PaketCardState extends State<_PaketCard> {
  final CartManager _cartManager = CartManager();
  bool _isInCart = false;

  @override
  void initState() {
    super.initState();
    _checkCartStatus();
  }

  Future<void> _checkCartStatus() async {
    final cartItems = await _cartManager.getCartItems();
    final convertedPaket = model.Paket(
      title: widget.paket.nama,
      speed: widget.paket.kecepatan,
      price: widget.paket.harga,
      isPromo: widget.paket.isPromo,
    );

    if (mounted) {
      setState(() {
        _isInCart = cartItems.any((item) => item.title == convertedPaket.title);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // NAVIGASI: Pindah ke DetailPaketScreen dengan membawa data
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPaketScreen(
              // Konversi dari model lokal ke model bersama
              paket: model.Paket(
                title: widget.paket.nama,
                speed: widget.paket.kecepatan,
                price: widget.paket.harga,
                isPromo: widget.paket.isPromo,
                description: '(Paket Internet ${widget.paket.nama} dengan kecepatan ${widget.paket.kecepatan} berlangganan selama 1 Bulan)'
              ),
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF9CA3AF).withAlpha((255 * 0.1).round()),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.paket.nama,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Broadband UpTo | ${widget.paket.kecepatan}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4B5563),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.paket.harga,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B82F6),
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  'assets/images/lightning-bolt.png',
                  width: 36,
                  height: 36,
                  color: Colors.grey.withAlpha((255 * 0.5).round()),
                ),
              ],
            ),
            if (widget.paket.isPromo) const _PromoTag(),
            if (_isInCart)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.white,
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'In Cart',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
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
}

class _EnhancedPaketCard extends StatefulWidget {
  const _EnhancedPaketCard({required this.paket, required this.index});

  final Paket paket;
  final int index;

  @override
  State<_EnhancedPaketCard> createState() => _EnhancedPaketCardState();
}

class _EnhancedPaketCardState extends State<_EnhancedPaketCard> {
  final CartManager _cartManager = CartManager();
  bool _isInCart = false;

  @override
  void initState() {
    super.initState();
    _checkCartStatus();
  }

  Future<void> _checkCartStatus() async {
    final cartItems = await _cartManager.getCartItems();
    final convertedPaket = model.Paket(
      title: widget.paket.nama,
      speed: widget.paket.kecepatan,
      price: widget.paket.harga,
      isPromo: widget.paket.isPromo,
    );

    if (mounted) {
      setState(() {
        _isInCart = cartItems.any((item) => item.title == convertedPaket.title);
      });
    }
  }

  Color _getSpeedColor(int speed) {
    if (speed >= 50) return const Color(0xFF3B82F6);  // Blue for ultra
    if (speed >= 30) return const Color(0xFF10B981); // Green for pro
    if (speed >= 20) return const Color(0xFFF59E0B); // Yellow for family
    return const Color(0xFF6366F1); // Indigo for basic
  }

  String _getSpeedIcon(int speed) {
    if (speed >= 50) return '🚀'; // Rocket for ultra
    if (speed >= 30) return '🔥'; // Fire for pro
    if (speed >= 20) return '👨‍👩‍👧‍👦'; // Family for family
    return '💡'; // Light for basic
  }

  String _getPackageDescription(String name, int speed) {
    if (speed >= 50) return 'Ideal untuk work from home & streaming HD';
    if (speed >= 30) return 'Cocok untuk browsing & streaming biasa';
    if (speed >= 20) return 'Pas untuk keluarga kecil & social media';
    return 'Starter untuk basic internet usage';
  }

  @override
  Widget build(BuildContext context) {
    final speed = int.tryParse(widget.paket.kecepatan.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    final speedColor = _getSpeedColor(speed);
    final speedIcon = _getSpeedIcon(speed);
    final description = _getPackageDescription(widget.paket.nama, speed);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPaketScreen(
              paket: model.Paket(
                title: widget.paket.nama,
                speed: widget.paket.kecepatan,
                price: widget.paket.harga,
                isPromo: widget.paket.isPromo,
                description: '(Paket Internet ${widget.paket.nama} dengan kecepatan ${widget.paket.kecepatan} berlangganan selama 1 Bulan)'
              ),
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.paket.isPromo
                ? const Color(0xFF3B82F6).withAlpha((255 * 0.3).round())
                : Colors.grey.withAlpha((255 * 0.1).round()),
            width: widget.paket.isPromo ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.paket.isPromo
                  ? const Color(0xFF3B82F6).withAlpha((255 * 0.15).round())
                  : Colors.black.withAlpha((255 * 0.05).round()),
              blurRadius: widget.paket.isPromo ? 20 : 10,
              spreadRadius: widget.paket.isPromo ? 0 : 0,
              offset: Offset(0, widget.paket.isPromo ? 8 : 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Main Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      // Speed Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [speedColor, speedColor.withAlpha((255 * 0.8).round())],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              speedIcon,
                              style: const TextStyle(fontSize: 14),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.paket.kecepatan,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Spacer
                      const Spacer(),

                      // Cart/Check Icon
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _isInCart ? Colors.green.shade50 : speedColor.withAlpha((255 * 0.1).round()),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _isInCart ? Colors.green : speedColor,
                            width: 2,
                          ),
                        ),
                        child: _isInCart
                            ? const Icon(Icons.check, color: Colors.green, size: 20)
                            : Icon(Icons.add_shopping_cart, color: speedColor, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Package Name
                  Text(
                    widget.paket.nama,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Description
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Divider
                  Divider(
                    color: Colors.grey[200],
                    height: 1,
                  ),

                  const SizedBox(height: 16),

                  // Price Row
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Harga Mulai',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      Text(
                        widget.paket.harga.split('*')[0].trim(),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Features Row - dibuat terpisah agar tidak overflow
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: _buildFeatureChip('Setup Gratis', Icons.flash_on),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildFeatureChip('24/7 Support', Icons.support_agent),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Promo Badge
            if (widget.paket.isPromo) const _EnhancedPromoTag(),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF3B82F6).withAlpha((255 * 0.1).round()),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 11, color: const Color(0xFF3B82F6)),
          const SizedBox(width: 3),
          Flexible(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: Color(0xFF3B82F6),
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _EnhancedPromoTag extends StatelessWidget {
  const _EnhancedPromoTag();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -10,
      right: 20,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
            bottomLeft: Radius.circular(4),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF3B82F6).withAlpha((255 * 0.3).round()),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_fire_department, color: Colors.white, size: 16),
            SizedBox(width: 4),
            Text(
              'PROMO',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoTag extends StatelessWidget {
  const _PromoTag();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -27,
      right: -20,
      child: Container(
        width: 300,
        height: 110,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/Mask Group.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: const Align(
          alignment: Alignment(0.8, -0.8),
          child: Text(
            'Promo',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
