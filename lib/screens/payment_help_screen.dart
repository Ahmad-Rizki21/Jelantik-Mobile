import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentHelpScreen extends StatelessWidget {
  const PaymentHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Bantuan Pembayaran',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 32),
            _buildPaymentGuides(),
            const SizedBox(height: 32),
            _buildContactSupport(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.help_outline,
            color: Color(0xFF3B82F6),
            size: 32,
          ),
          const SizedBox(height: 12),
          const Text(
            'Butuh bantuan pembayaran?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Panduan lengkap untuk melakukan pembayaran dengan berbagai metode yang tersedia',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentGuides() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tata Cara Pembayaran',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),

        _buildPaymentMethodGuide(
          'Minimarket (Alfamart/Alfamidi)',
          Icons.store,
          [
            '1. Pilih metode pembayaran Minimarket',
            '2. Klik "Pay Now" untuk kode pembayaran',
            '3. Catat atau screenshot kode pembayaran',
            '4. Bayar di Alfamart/Alfamidi terdekat',
            '5. Sebutkan kode pembayaran ke kasir',
            '6. Simpan struk pembayaran sebagai bukti',
            '7. Pembayaran akan diproses maksimal 1x24 jam'
          ],
        ),

        const SizedBox(height: 16),

        _buildPaymentMethodGuide(
          'Transfer Bank',
          Icons.account_balance,
          [
            '1. Pilih bank tujuan yang diinginkan',
            '2. Klik "Pay Now" untuk detail transfer',
            '3. Catat nomor virtual account (VA)',
            '4. Transfer melalui ATM/Internet Banking/Mobile Banking',
            '5. Masukkan nomor VA dan jumlah yang tepat',
            '6. Simpan bukti transfer',
            '7. Pembayaran akan diproses otomatis'
          ],
        ),

        const SizedBox(height: 16),

        _buildPaymentMethodGuide(
          'E-Wallet',
          Icons.account_balance_wallet,
          [
            '1. Pilih E-Wallet (DANA/OVO/GoPay)',
            '2. Klik "Pay Now" untuk redirect ke aplikasi E-Wallet',
            '3. Konfirmasi pembayaran di aplikasi E-Wallet',
            '4. Masukkan PIN/biometrik untuk verifikasi',
            '5. Pembayaran akan diproses secara real-time',
            '6. Simpan notifikasi pembayaran berhasil'
          ],
        ),

        const SizedBox(height: 16),

        _buildPaymentMethodGuide(
          'QRIS',
          Icons.qr_code,
          [
            '1. Pilih metode pembayaran QRIS',
            '2. Klik "Pay Now" untuk menampilkan QR Code',
            '3. Buka aplikasi E-Wallet atau Mobile Banking',
            '4. Pilih menu "Scan QR Code"',
            '5. Arahkan kamera ke QR Code yang ditampilkan',
            '6. Konfirmasi jumlah pembayaran',
            '7. Masukkan PIN untuk menyelesaikan pembayaran'
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentMethodGuide(String title, IconData icon, List<String> steps) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: const Color(0xFF3B82F6),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...steps.map((step) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              step,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildContactSupport() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF3B82F6).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3B82F6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.support_agent,
                color: Color(0xFF3B82F6),
                size: 24,
              ),
              SizedBox(width: 8),
              Text(
                'Butuh Bantuan Tambahan?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Hubungi Customer Service kami untuk bantuan lebih lanjut',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildContactButton(
                  'WhatsApp',
                  Icons.message,
                  () => _launchWhatsApp(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildContactButton(
                  'Telepon',
                  Icons.phone_outlined,
                  () => _launchPhone(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildContactButton(
                  'Email',
                  Icons.email_outlined,
                  () => _launchEmail(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactButton(String label, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF3B82F6)),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF3B82F6),
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF3B82F6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchWhatsApp() async {
    final Uri whatsappUri = Uri.parse('https://wa.me/6281234567890?text=Halo,%20saya%20butuh%20bantuan%20pembayaran');

    try {
      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Could not launch WhatsApp: $e');
    }
  }

  Future<void> _launchPhone() async {
    final Uri phoneUri = Uri.parse('tel:+6281234567890');

    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Could not launch phone: $e');
    }
  }

  Future<void> _launchEmail() async {
    final Uri emailUri = Uri.parse('mailto:support@jelantik.com?subject=Bantuan%20Pembayaran');

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Could not launch email: $e');
    }
  }
}