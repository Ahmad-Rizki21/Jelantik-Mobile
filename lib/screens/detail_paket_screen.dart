import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/screens/customer_type_selection_screen.dart';
import 'package:flutter_application_1/services/cart_manager.dart';
import 'package:flutter_application_1/screens/cart_screen.dart';

class DetailPaketScreen extends StatefulWidget {
  final Paket paket;

  const DetailPaketScreen({super.key, required this.paket});

  @override
  State<DetailPaketScreen> createState() => _DetailPaketScreenState();
}

class _DetailPaketScreenState extends State<DetailPaketScreen> {
  final CartManager _cartManager = CartManager();
  bool _isInCart = false;

  @override
  void initState() {
    super.initState();
    _checkIfInCart();
  }

  Future<void> _checkIfInCart() async {
    final cartItems = await _cartManager.getCartItems();
    setState(() {
      _isInCart = cartItems.any((item) => item.title == widget.paket.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      bottomNavigationBar: _buildFooter(context),
      body: Stack(
        children: [
          // Background image dari asset Rectangle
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
          // Konten utama
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                expandedHeight: 205,
                elevation: 50,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    onPressed: () async {
                      final cartItems = await _cartManager.getCartItems();
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CartScreen(cartItems: cartItems),
                          ),
                        );
                      }
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: _buildHeaderContent(),
                ),
              ),
              SliverToBoxAdapter(
                child: _buildWhiteCardContent(),
              ),
            ],
          ),
        ],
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
          const SizedBox(height: 0),
          Text(
            widget.paket.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 0),
          Text(
            'Up To ${widget.paket.speed}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 0),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha((255 * 0.2).round()),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withAlpha((255 * 0.3).round())),
            ),
            child: const Text(
              'Berlangganan',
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

  Widget _buildWhiteCardContent() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFF9FAFB),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info rows
            _buildInfoRow('Masa Aktif', widget.paket.activePeriod),
            const SizedBox(height: 16),
            _buildInfoRow('Internet', widget.paket.speed),
            const SizedBox(height: 24),
            // Informasi tambahan
            const Text(
              'Informasi tambahan:',
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            // Tab bar
            DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  const TabBar(
                    tabs: [
                      Tab(text: 'Deskripsi'),
                      Tab(text: 'Syarat & Ketentuan'),
                    ],
                    labelColor: Color(0xFF3B82F6),
                    unselectedLabelColor: Color(0xFF999999),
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
                    height: 80,
                    child: TabBarView(
                      children: [
                        SingleChildScrollView(
                          child: Text(
                            widget.paket.description,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                              height: 1.4,
                            ),
                          ),
                        ),
                        const SingleChildScrollView(
                          child: Text(
                            'Syarat & Ketentuan akan ditampilkan di sini.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100), // Space untuk footer
          ],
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

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 34),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha((255 * 0.1).round()),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Harga',
                  style: TextStyle(
                    color: Color(0xFF4B5563),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  widget.paket.price.split('*')[0].trim(),
                  style: const TextStyle(
                    color: Color(0xFF3B82F6),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Implement Cart functionality
                      _cartManager.addToCart(widget.paket).then((_) {
                        setState(() {
                          _isInCart = true;
                        });
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Paket ditambahkan ke keranjang'),
                              backgroundColor: Colors.green,
                              action: SnackBarAction(
                                label: 'Lihat Keranjang',
                                textColor: Colors.white,
                                onPressed: () {
                                  // Don't need async here since we're already in synchronous context
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CartScreen(cartItems: [widget.paket]),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        }
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF3B82F6)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      _isInCart ? 'In Cart' : 'Add to Cart',
                      style: TextStyle(
                        fontSize: 16,
                        color: _isInCart ? Colors.green : Color(0xFF3B82F6),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigasi ke CustomerTypeSelectionScreen untuk memilih status pelanggan
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CustomerTypeSelectionScreen(
                            selectedPaket: widget.paket,
                          ),
                        ),
                      );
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
                      'Langganan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}