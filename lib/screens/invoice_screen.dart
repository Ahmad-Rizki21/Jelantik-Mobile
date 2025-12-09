import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/screens/payment_screen.dart';

class InvoiceScreen extends StatelessWidget {
  final String invoiceNumber;
  final String period;
  final String packageName;
  final String speed;
  final String amount;
  final String dueDate;
  final String status; // 'Belum Bayar' or 'Sudah Bayar'

  const InvoiceScreen({
    super.key,
    required this.invoiceNumber,
    required this.period,
    required this.packageName,
    required this.speed,
    required this.amount,
    required this.dueDate,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final isPaid = status == 'Sudah Bayar';

    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Detail Tagihan',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.black),
            onPressed: () {
              // Download invoice functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Download invoice')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInvoiceStatus(),
            const SizedBox(height: 24),
            _buildInvoiceDetails(),
            const SizedBox(height: 24),
            _buildPackageDetails(),
            const SizedBox(height: 24),
            _buildPaymentDetails(),
            const SizedBox(height: 32),
            if (!isPaid) _buildPayButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceStatus() {
    final isPaid = status == 'Sudah Bayar';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isPaid ? const Color(0xFF10B981) : const Color(0xFFEF4444),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isPaid ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            isPaid ? Icons.check_circle : Icons.pending,
            color: Colors.white,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            status,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (!isPaid)
            const Text(
              'Segera lakukan pembayaran sebelum jatuh tempo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }

  Widget _buildInvoiceDetails() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          const Text(
            'Informasi Tagihan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow('No. Invoice', invoiceNumber),
          _buildDetailRow('Periode', period),
          _buildDetailRow('Jatuh Tempo', dueDate),
          _buildDetailRow('Status Pembayaran', status),
        ],
      ),
    );
  }

  Widget _buildPackageDetails() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          const Text(
            'Detail Paket',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Nama Paket', packageName),
          _buildDetailRow('Kecepatan', speed),
          _buildDetailRow('Harga', amount),
        ],
      ),
    );
  }

  Widget _buildPaymentDetails() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          const Text(
            'Rincian Pembayaran',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Harga Paket', amount),
          _buildDetailRow('PPN (11%)', 'Rp 18.315'),
          _buildDetailRow('Administrasi', 'Rp 5.000'),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _buildDetailRow(
            'Total Pembayaran',
            'Rp 189.815',
            isBold: true,
            valueColor: const Color(0xFF3B82F6),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isBold = false, Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: const Color(0xFF6B7280),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: valueColor ?? const Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Create a dummy package for payment
          final dummyPaket = Paket(
            title: 'Tagihan $packageName - $period',
            speed: speed,
            price: 'Rp 189.815* / Bulan',
            isPromo: false,
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PaymentScreen(
                paket: dummyPaket,
                totalAmount: 'Rp 189.815',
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
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.payment),
            SizedBox(width: 8),
            Text(
              'Bayar Sekarang',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}