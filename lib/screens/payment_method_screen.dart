import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/services/xendit_payment_service.dart';
import 'package:flutter_application_1/screens/payment_success_screen.dart';

class PaymentMethodScreen extends StatefulWidget {
  final Paket paket;

  const PaymentMethodScreen({super.key, required this.paket});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  final XenditPaymentService _xenditService = XenditPaymentService();
  bool _isLoading = false;

  // Fungsi untuk memproses pembayaran
  void _processPayment(String method) async {
    setState(() {
      _isLoading = true;
    });

    // Contoh memanggil service Xendit.
    // Anda perlu menyesuaikan parameter ini sesuai kebutuhan.
    // Misalnya, untuk membuat invoice:
    if (method == 'INVOICE') {
      final externalId = 'invoice-${DateTime.now().millisecondsSinceEpoch}';
      // Ambil harga dari string, contoh: "Rp 150.000*" -> 150000
      final amountString = widget.paket.price.replaceAll(RegExp(r'[^0-9]'), '');
      final amount = double.tryParse(amountString) ?? 0.0;

      final result = await _xenditService.createInvoice(
        externalId: externalId,
        amount: amount,
        payerEmail: 'customer@example.com', // Ganti dengan email user
        description: 'Pembayaran paket ${widget.paket.title}',
      );

      if (result != null && result['invoice_url'] != null) {
        // Arahkan user ke invoice URL, misalnya menggunakan webview
        print('Invoice URL: ${result['invoice_url']}');

        // TODO: Tampilkan WebView atau tunggu konfirmasi pembayaran (webhook)
        
        // --- TAMBAHKAN INI SETELAH PEMBAYARAN DIKONFIRMASI SUKSES ---
        // (Untuk sekarang, kita anggap invoice dibuat = sukses)
        
        Navigator.pushReplacement( // Gunakan pushReplacement
          context,
          MaterialPageRoute(
            builder: (context) => const PaymentSuccessScreen(
              paket: Paket(
                title: 'Internet Package',
                speed: 'Unknown',
                price: '0',
              ),
              totalAmount: 'Rp 0',
              paymentMethod: 'ewallet',
              eWalletName: 'OVO',
            ),
          ),
        );
        // -----------------------------------------------------------

    } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal membuat invoice.')),
        );
    }
    }

    // Tambahkan logika untuk metode pembayaran lain di sini (VA, QRIS, dll.)

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Metode Pembayaran'),
        backgroundColor: const Color(0xFF3B82F6),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                ListTile(
                  leading: const Icon(Icons.receipt_long),
                  title: const Text('Semua Metode Pembayaran (Invoice)'),
                  subtitle: const Text('Kartu Kredit, VA, E-Wallet, dll.'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _processPayment('INVOICE'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.qr_code),
                  title: const Text('QRIS'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Panggil fungsi untuk membuat QRIS
                    print('Memilih QRIS');
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.account_balance),
                  title: const Text('Virtual Account'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Panggil fungsi untuk membuat Virtual Account
                    print('Memilih Virtual Account');
                  },
                ),
                const Divider(),
              ],
            ),
    );
  }
}