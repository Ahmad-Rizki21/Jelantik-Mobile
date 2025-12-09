import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Untuk Clipboard
import 'package:intl/intl.dart'; // Untuk format Rupiah
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/screens/payment_success_screen.dart';

class PaymentMinimarketScreen extends StatefulWidget {
  final String paymentCode;
  final double amount;
  final DateTime expiryDate;
  final Paket? paket;

  const PaymentMinimarketScreen({
    super.key,
    required this.paymentCode,
    required this.amount,
    required this.expiryDate,
    this.paket,
  });

  @override
  _PaymentMinimarketScreenState createState() => _PaymentMinimarketScreenState();
}

class _PaymentMinimarketScreenState extends State<PaymentMinimarketScreen> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    // Hitung sisa waktu awal
    _remainingTime = widget.expiryDate.difference(DateTime.now());

    // Mulai timer yang berjalan setiap detik
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        final now = DateTime.now();
        _remainingTime = widget.expiryDate.difference(now);

        if (_remainingTime.isNegative) {
          _remainingTime = Duration.zero;
          _timer?.cancel();
        }
      });
    });
  }

  // Format durasi menjadi "HH jam MM menit SS detik"
  String _formatDuration(Duration duration) {
    if (duration.isNegative || duration.inSeconds == 0) {
      return "Waktu Habis";
    }
    
    final hours = duration.inHours.toString().padLeft(2, '0');
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    
    // Sesuaikan format seperti di desain Anda
    return "$hours jam $minutes menit $seconds detik"; 
  }

  @override
  void dispose() {
    _timer?.cancel(); // Sangat penting untuk membatalkan timer!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Format mata uang
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final formattedAmount = currencyFormatter.format(widget.amount);

    return Scaffold(
      appBar: AppBar(
        title: Text("Payment"),
        // Anda bisa tambahkan subtitle jika mau
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(30.0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              "Via minimarket",
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ),
        ),
      ),
      // Halaman ini mungkin punya BottomNavBar, jadi saya tidak atur
      // backgroundColor: Colors.white, 
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildInfoCard(
              "Batas Pembayaran:",
              _formatDuration(_remainingTime),
              isTimer: true,
            ),
            SizedBox(height: 24),
            _buildInfoCard(
              "Jumlah tagihan:",
              formattedAmount,
            ),
            SizedBox(height: 24),
            _buildPaymentCodeCard(
              "Nomor tagihan:",
              widget.paymentCode,
            ),
            Spacer(), // Mendorong ke bawah
            Divider(),
            // Tombol Simulasi Pembayaran Berhasil
            Container(
              width: double.infinity,
              height: 50,
              margin: const EdgeInsets.only(bottom: 16),
              child: ElevatedButton.icon(
                onPressed: () {
                  _simulatePaymentSuccess(context);
                },
                icon: const Icon(Icons.check_circle, size: 20),
                label: const Text('Simulasi Pembayaran Berhasil'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                // Arahkan ke halaman bantuan
              },
              child: Text(
                "Ada masalah? Klik disini",
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk card info
  Widget _buildInfoCard(String title, String value, {bool isTimer = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: isTimer ? Color(0xFF000080) : Colors.black,
          ),
        ),
      ],
    );
  }

  // Widget helper khusus untuk payment code
  Widget _buildPaymentCodeCard(String title, String code) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
        SizedBox(height: 8),
        Text(
          code,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF000080),
            letterSpacing: 1.5, // Beri sedikit jarak
          ),
        ),
        SizedBox(height: 12),
        TextButton.icon(
          icon: Icon(Icons.copy, size: 18),
          label: Text("Salin Kode"),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: code));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Kode pembayaran disalin!')),
            );
          },
        ),
      ],
    );
  }

  void _simulatePaymentSuccess(BuildContext context) {
    // Tampilkan loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 20),
            Text('Memproses pembayaran...'),
          ],
        ),
      ),
    );

    // Simulasi delay processing
    Future.delayed(const Duration(seconds: 2), () {
      // Close loading dialog
      Navigator.of(context).pop();

      // Navigasi ke success screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => PaymentSuccessScreen(
            paket: widget.paket ?? const Paket(
              title: 'Internet Package',
              speed: 'Unknown',
              price: '0',
            ),
            totalAmount: 'Rp ${widget.amount.toStringAsFixed(0)}',
            paymentMethod: 'minimarket',
            paymentCode: widget.paymentCode,
          ),
        ),
      );
    });
  }
}