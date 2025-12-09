import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/models/paket_model.dart' as model;
import 'package:flutter_application_1/models/pelanggan_model.dart';
import 'package:flutter_application_1/screens/paket_saya_screen.dart';
import 'package:flutter_application_1/screens/detail_paket_screen.dart';
import 'package:flutter_application_1/screens/pilih_paket_screen.dart';
import 'package:flutter_application_1/screens/speed_test_screen_pro.dart';
import 'package:flutter_application_1/screens/cart_screen.dart';
import 'package:flutter_application_1/screens/pembayaran_screen.dart';
import 'package:flutter_application_1/screens/ticket_screen.dart';
import 'package:flutter_application_1/screens/router_setup_screen.dart';
import 'package:flutter_application_1/services/cart_manager.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Temporarily disabled
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isAccountSwitcherOpen = false;
  final CartManager _cartManager = CartManager();
  int _cartItemCount = 0;
  late Pelanggan _currentPelanggan;

  @override
  void initState() {
    super.initState();
    _currentPelanggan = Pelanggan.dummy(); // Initialize with dummy data
    _updateCartCount();
  }

  Future<void> _updateCartCount() async {
    final cartItems = await _cartManager.getCartItems();
    if (mounted) {
      setState(() {
        _cartItemCount = cartItems.length;
      });
    }
  }

  void _toggleAccountSwitcher() {
    setState(() {
      _isAccountSwitcherOpen = !_isAccountSwitcherOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Update cart count when building
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateCartCount();
    });

    // Set status bar style untuk kontras dengan background terang
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent status bar
      statusBarIconBrightness: Brightness.dark, // Dark icons
      statusBarBrightness: Brightness.dark, // For iOS
    ));

    final double topPadding = MediaQuery.of(context).padding.top;
    const double profileCardHeight = 68.0;
    final double popupTopPosition = topPadding + profileCardHeight + 8;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF), // Same background as other screens
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.fromLTRB(16.0, topPadding + 8.0, 16.0, 8.0),
            children: [
              SizedBox(height: 68), // Space for profile card
              SizedBox(height: 24),
              _CombinedSubscriptionSection(pelanggan: _currentPelanggan),
              SizedBox(height: 24),
              _ActionMenuSection(
                cartItemCount: _cartItemCount,
                onCartTap: () => _navigateToCart(context),
              ),
              SizedBox(height: 24),
              const _SpecialOfferSection(),
              SizedBox(height: 24),
            ],
          ),
          // Profile card positioned at top
          Positioned(
            top: topPadding + 8.0,
            left: 16,
            right: 16,
            child: _buildProfileCard(pelanggan: _currentPelanggan),
          ),
          // Overlay for the account switcher
          if (_isAccountSwitcherOpen)
            GestureDetector(
              onTap: _toggleAccountSwitcher,
              // ignore: deprecated_member_use
              child: Container(color: Colors.black.withAlpha((255 * 0.2).round())),
            ),
          // Animated Account Switcher Popup
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: _isAccountSwitcherOpen ? popupTopPosition : -350,
            left: 16,
            right: 16,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _isAccountSwitcherOpen ? 1.0 : 0.0,
              child: _AccountSwitcherContent(pelanggan: _currentPelanggan),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard({required Pelanggan pelanggan}) {
    return InkWell(
      onTap: _toggleAccountSwitcher,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 68,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(230),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/images/Ellipse 245.png'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Hi, ${pelanggan.nama}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedRotation(
                        turns: _isAccountSwitcherOpen ? 0.5 : 0,
                        duration: const Duration(milliseconds: 300),
                        child: Image.asset(
                          'assets/images/Line 1.png',
                          width: 25,
                          height: 10,
                        ),
                      ),
                      Text(
                        pelanggan.idPelanggan.replaceAll('FTTH-', ''),
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1F2937),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 5),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pindahkan _launchURL ke sini agar bisa diakses oleh seluruh screen
  Future<void> _launchURL(BuildContext context, String url) async {
    debugPrint('Attempting to launch: $url');
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      bool launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (launched) {
        debugPrint('Successfully launched $url');
      } else {
        debugPrint('Failed to launch $url, but canLaunchUrl was true.');
      }
    } else {
      debugPrint('Could not launch $url');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak dapat membuka $url. Pastikan konfigurasi benar.')),
      );
    }
  }

  Future<void> _navigateToCart(BuildContext context) async {
    final cartItems = await _cartManager.getCartItems();
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CartScreen(cartItems: cartItems),
        ),
      ).then((_) {
        // Update cart count when returning from cart screen
        _updateCartCount();
      });
    }
  }
}

class _CombinedSubscriptionSection extends StatelessWidget {
  const _CombinedSubscriptionSection({required this.pelanggan});

  final Pelanggan pelanggan;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withAlpha((255 * 0.3).round()),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          _SubscriptionCard(pelanggan: pelanggan),
          _InternetDetailsCard(),
        ],
      ),
    );
  }
}

class _SubscriptionCard extends StatelessWidget {
  const _SubscriptionCard({required this.pelanggan});

  final Pelanggan pelanggan;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFF3B82F6),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _BillingInfoCard(pelanggan: pelanggan)),
            const SizedBox(width: 12),
            const Expanded(child: _PackageInfoCard()),
          ],
        ),
      ),
    );
  }
}

class _BillingInfoCard extends StatelessWidget {
  const _BillingInfoCard({required this.pelanggan});

  final Pelanggan pelanggan;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header dengan Tagihan Lunas dan ikon centang
          Row(
            children: [
              const Text(
                'Tagihan Lunas',
                style: TextStyle(
                  color: Color(0xFF3B82F6),
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.check_circle,
                color: Color(0xFF3B82F6),
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 6),

          // ID Pelanggan
          Row(
            children: [
              const Icon(
                Icons.person_outline,
                color: Color(0xFF6B7280),
                size: 12,
              ),
              const SizedBox(width: 4),
              const Text(
                'ID Pelanggan',
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            pelanggan.idPelanggan,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          
          // Aktif hingga text - dikeataskan sedikit
          const Text(
            'Aktif hingga',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 2),
          
          // Tanggal dengan format yang lebih kompak sesuai desain
          Text(
            '${pelanggan.aktifHingga.day.toString().padLeft(2, '0')} ${Pelanggan.months[pelanggan.aktifHingga.month - 1]}\n${pelanggan.aktifHingga.year}',
            style: const TextStyle(
              color: Color(0xFF1E40AF),
              fontWeight: FontWeight.bold,
              fontSize: 16,
              height: 1.1,
            ),
          ),
          const Spacer(),
          
          // Tagihan selanjutnya sesuai gambar
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 10,
              ),
              children: [
                const TextSpan(
                  text: 'Tagihan selanjunya ',
                  style: TextStyle(
                    color: Color(0xFF6B7280), // Abu-abu
                  ),
                ),
                TextSpan(
                  text: pelanggan.tagihanSelanjutnya,
                  style: const TextStyle(
                    color: Color(0xFF1E40AF), // Biru tua sama dengan tanggal
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PackageInfoCard extends StatelessWidget {
  const _PackageInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Spacer untuk mendorong konten ke tengah secara vertikal
          const Spacer(),
          // Grup untuk 'Spark' dan kecepatan
          Column(
            children: [
              const Text(
                'Spark',
                style: TextStyle(
                  color: Color(0xFF3B82F6), // Warna biru
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // Jarak vertikal yang kecil
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  const Text(
                    '50',
                    style: TextStyle(
                      color: Color(0xFF1E40AF), // Dark Blue
                      fontWeight: FontWeight.w800,
                      fontSize: 36,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Mbps',
                    style: TextStyle(
                      color: Color(0xFF1E40AF), // Dark Blue
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Spacer untuk mendorong konten ke tengah secara vertikal
          const Spacer(),
          // Info ONT di bagian bawah dan di tengah
          Center(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  color: Color.fromARGB(255, 19, 19, 19),
                  fontSize: 10,
                ),
                children: [
                  TextSpan(
                    text: 'ONT : ',
                    style: TextStyle(
                      fontWeight: FontWeight.normal, // ONT tidak tebal
                    ),
                  ),
                  TextSpan(
                    text: 'ZTEGC6937B3',
                    style: TextStyle(
                      fontWeight: FontWeight.bold, // SN tebal/bold
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _InternetDetailsCard extends StatelessWidget {
  const _InternetDetailsCard();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PaketSayaScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        child: const Row(
          children: [
            _CustomCircleIcon(),
            SizedBox(width: 12),
            _InternetInfo(),
            _BroadbandInfo(),
            SizedBox(width: 8),
            Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class _CustomCircleIcon extends StatelessWidget {
  const _CustomCircleIcon();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 32,
      height: 32,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _CircleBackground(),
          _SubtractIcon(),
        ],
      ),
    );
  }
}

class _CircleBackground extends StatelessWidget {
  const _CircleBackground();

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: Colors.grey[300],
      foregroundImage: const AssetImage('assets/images/Subtract.png'),
      child: const SizedBox.shrink(),
    );
  }
}

class _SubtractIcon extends StatelessWidget {
  const _SubtractIcon();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 0.5),
        child: Image.asset(
          'assets/images/Subtract (1).png',
          height: 18.01,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
          errorBuilder: (context, error, stackTrace) {
            debugPrint('Error loading Subtract (1).png: $error');
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _InternetInfo extends StatelessWidget {
  const _InternetInfo();

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Internet',
            style: TextStyle(color: Color(0xFF11317D), fontSize: 14),
          ),
          Text(
            'Sampai dengan',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF11317D),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _BroadbandInfo extends StatelessWidget {
  const _BroadbandInfo();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'Broadband UpTo',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF11317D),
            fontSize: 14,
          ),
        ),
        Text(
          '10 Mbps',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF11317D),
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

// ignore: unused_element
class _LineIndicator extends StatelessWidget {
  const _LineIndicator();

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/Line 2.png', height: 12);
  }
}

class _ActionMenuSection extends StatelessWidget {
  const _ActionMenuSection({
    required this.cartItemCount,
    required this.onCartTap,
  });

  final int cartItemCount;
  final VoidCallback onCartTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((255 * 0.05).round()),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
        child: Row(
          children: [
            _buildActionItem(
              context: context,
              icon: Icons.payment,
              label: 'Pembayaran',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PembayaranScreen(),
                  ),
                );
              },
            ),
            // Cart Button with Badge
            _buildCartActionItem(
              context: context,
              itemCount: cartItemCount,
              onTap: onCartTap,
            ),
            _buildActionItem(
              context: context,
              icon: Icons.support_agent,
              label: 'Layanan\nPelanggan',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TicketScreen(),
                  ),
                );
              },
            ),
            _buildActionItem(
              context: context,
              icon: Icons.speed_outlined,
              label: 'SpeedTest Pro',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SpeedTestScreenPro()),
                );
              },
            ),
            _buildActionItem(
              context: context,
              icon: Icons.router,
              label: 'Ont / Router',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RouterSetupScreen(),
                  ),
                );
              },
            ),
            // --- PERUBAHAN DIMULAI DI SINI ---
           _buildActionItem(
              context: context,
              icon: Icons.photo_camera, // Temporary replacement for FontAwesomeIcons.instagram
              label: 'Instagram',
              onTap: () {
                debugPrint('Instagram button TAPPED!'); // Log 5: Memastikan onTap bekerja
                context.findAncestorStateOfType<_HomeScreenState>()?._launchURL(context, 'https://www.instagram.com/artacomindojejaring/');
              },
            ),
           _buildActionItem(
              context: context,
              icon: Icons.message, // Temporary replacement for FontAwesomeIcons.twitter
              label: 'Twitter',
              onTap: () {
                debugPrint('Twitter button TAPPED!'); // Log 6: Memastikan onTap bekerja
                context.findAncestorStateOfType<_HomeScreenState>()?._launchURL(context, 'https://x.com/artacomindo');
              },
            ),
            _buildActionItem(
              context: context,
              icon: Icons.language,
              label: 'Website',
              onTap: () {
                debugPrint('Website button TAPPED!'); // Log 7: Memastikan onTap bekerja
                context.findAncestorStateOfType<_HomeScreenState>()?._launchURL(context, 'https://www.jelantik.com');
              },
            ),
            // --- PERUBAHAN BERAKHIR DI SINI ---
          ],
        ),
      ),
    );
  }

  Widget _buildCartActionItem({
    required BuildContext context,
    required int itemCount,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Icon(Icons.shopping_cart, color: Colors.black87, size: 28),
                if (itemCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        itemCount > 9 ? '9+' : itemCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Cart',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.black87, size: 28), // Replaced FaIcon with Icon
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountSwitcherContent extends StatelessWidget {
  const _AccountSwitcherContent({required this.pelanggan});

  final Pelanggan pelanggan;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((255 * 0.1).round()),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pilih akun',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFD1D5DB), thickness: 1.5),
          const SizedBox(height: 16),
          _AccountInfo(pelanggan: pelanggan),
        ],
      ),
    );
  }
}

class _AccountInfo extends StatelessWidget {
  const _AccountInfo({required this.pelanggan});

  final Pelanggan pelanggan;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          pelanggan.nama,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2563EB),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          pelanggan.idPelanggan,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          pelanggan.email,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Aktif hingga ${pelanggan.formattedAktifHingga}',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color.fromARGB(255, 24, 24, 24),
          ),
        ),
      ],
    );
  }
}

// Part 3: Special Offer Section

class _SpecialOfferSection extends StatelessWidget {
  const _SpecialOfferSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _EnhancedSpecialOfferHeader(),
          const SizedBox(height: 16),
          _EnhancedOffersList(),
          const SizedBox(height: 16),
          _ViewAllPromoButton(),
        ],
      ),
    );
  }
}

class _EnhancedSpecialOfferHeader extends StatelessWidget {
  const _EnhancedSpecialOfferHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Special Offers',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
              Text(
                'Pilihan paket terbaik dengan harga spesial',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF3B82F6).withAlpha((255 * 0.1).round()),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'LIMITED',
            style: TextStyle(
              fontSize: 10,
              color: Color(0xFF3B82F6),
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      ],
    );
  }
}


class _ViewAllPromoButton extends StatelessWidget {
  const _ViewAllPromoButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PilihPaketScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B82F6),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Lihat Semua Promo',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8),
            Icon(
              Icons.arrow_forward,
              color: Colors.white,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class _EnhancedOffersList extends StatelessWidget {
  const _EnhancedOffersList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _EnhancedOfferCard(
          title: 'Lighting',
          speed: '10 Mbps',
          price: 'Rp 166,500* / Bulan',
          originalPrice: 'Rp 200,000 / Bulan',
          discount: '17%',
          features: ['Basic Internet', 'Email Support'],
          color: const Color(0xFF6366F1),
          icon: '💡',
          isMostPopular: true,
        ),
        const SizedBox(height: 12),
        _EnhancedOfferCard(
          title: 'Family Speed',
          speed: '20 Mbps',
          price: 'Rp 231,990* / Bulan',
          originalPrice: 'Rp 389,000 / Bulan',
          discount: '40%',
          features: ['Streaming HD', 'Multiuser Support', 'Online Gaming'],
          color: const Color(0xFF3B82F6),
          icon: '🚀',
        ),
      ],
    );
  }
}

class _EnhancedOfferCard extends StatelessWidget {
  const _EnhancedOfferCard({
    required this.title,
    required this.speed,
    required this.price,
    this.originalPrice,
    this.discount,
    this.features = const [],
    required this.color,
    required this.icon,
    this.isMostPopular = false,
  });

  final String title;
  final String speed;
  final String price;
  final String? originalPrice;
  final String? discount;
  final List<String> features;
  final Color color;
  final String icon;
  final bool isMostPopular;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isMostPopular ? const Color(0xFF3B82F6) : Colors.grey.withAlpha((255 * 0.2).round()),
          width: isMostPopular ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withAlpha((255 * 0.1).round()),
            blurRadius: isMostPopular ? 12 : 6,
            offset: const Offset(0, 4),
          ),
          if (isMostPopular)
            BoxShadow(
              color: const Color(0xFF3B82F6).withAlpha((255 * 0.2).round()),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPaketScreen(
                    paket: model.Paket(
                      title: title,
                      speed: speed,
                      price: price,
                      isPromo: true,
                      description: '(Paket Internet $title dengan kecepatan $speed berlangganan selama 1 Bulan)',
                    ),
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  children: [
                    // Icon Section
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withAlpha((255 * 0.1).round()),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        icon,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Title Section
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          Text(
                            speed,
                            style: TextStyle(
                              fontSize: 14,
                              color: color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Popular Badge
                    if (isMostPopular)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B82F6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          '⭐ POPULER',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 12),

                // Features
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: features.map((feature) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.withAlpha((255 * 0.1).round()),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      feature,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  )).toList(),
                ),

                const SizedBox(height: 12),

                // Divider
                Divider(color: Colors.grey.withAlpha((255 * 0.1).round())),

                const SizedBox(height: 12),

                // Price Section
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (originalPrice != null)
                            Text(
                              originalPrice!,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[500],
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          Text(
                            price,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (discount != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'HEMAT $discount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Promo Badge (for non-popular items)
          if (discount != null && !isMostPopular)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'HEMAT $discount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}


