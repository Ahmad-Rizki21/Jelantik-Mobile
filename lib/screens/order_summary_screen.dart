import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/screens/payment_minimarket_screen.dart';
import 'package:flutter_application_1/screens/payment_success_screen.dart';

class OrderSummaryScreen extends StatelessWidget {
  final Paket paket;
  final String totalAmount;
  final String paymentMethod;
  final String selectedBankTransfer;
  final String selectedEWallet;

  const OrderSummaryScreen({
    super.key,
    required this.paket,
    required this.totalAmount,
    required this.paymentMethod,
    required this.selectedBankTransfer,
    required this.selectedEWallet,
  });

  // Generate payment code for minimarket
  String _generatePaymentCode() {
    final now = DateTime.now();
    final randomSuffix = now.millisecondsSinceEpoch % 10000;
    return '88508${randomSuffix.toString().padLeft(4, '0')}';
  }

  // Generate expiry date (24 hours from now)
  DateTime _generateExpiryDate() {
    return DateTime.now().add(const Duration(hours: 24));
  }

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
          'Order Summary',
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
            _buildInvoiceInfo(),
            const SizedBox(height: 24),
            _buildDescription(),
            const SizedBox(height: 32),
            _buildOrderDetails(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(context),
    );
  }

  Widget _buildInvoiceInfo() {
    final now = DateTime.now();
    final invoiceNumber = 'Jelantik/ftth/AhmadKherul/September-${now.day}-${now.year}';
    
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
          const Text(
            'Invoice #:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            invoiceNumber,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    final now = DateTime.now();
    final endDate = now.add(const Duration(days: 30));
    final description = 'Biaya berlangganan internet up to ${paket.speed}, Periode Tgl ${now.day}-${endDate.day} ${_getMonthName(now.month)} ${now.year}';
    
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.description,
                  color: Color(0xFF3B82F6),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Description',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetails() {
    final basePrice = double.parse(totalAmount.replaceAll(RegExp(r'[^\d]'), ''));
    final subtotal = basePrice - 5000; // Mengurangi delivery fee
    final tax = subtotal * 0.11; // PPN 11%
    final totalFees = tax;
    final totalAmountDue = subtotal + totalFees;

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
          _buildDetailRow(
            'Biaya berlangganan internet up to ${paket.speed}',
            'IDR ${subtotal.toStringAsFixed(0)}',
          ),
          const SizedBox(height: 8),
          _buildDetailRow(
            '1 × IDR ${subtotal.toStringAsFixed(0)}',
            '',
            isSubItem: true,
          ),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFE5E7EB)),
          const SizedBox(height: 16),
          _buildDetailRow('Subtotal', 'IDR ${subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 16),
          _buildDetailRow('Tax', 'IDR ${tax.toStringAsFixed(0)}'),
          const SizedBox(height: 8),
          _buildDetailRow('Total Fees', 'IDR ${totalFees.toStringAsFixed(0)}'),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFE5E7EB), thickness: 2),
          const SizedBox(height: 16),
          _buildDetailRow(
            'Total Amount Due',
            'IDR ${totalAmountDue.toStringAsFixed(0)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String amount, {bool isTotal = false, bool isSubItem = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : (isSubItem ? 12 : 14),
              fontWeight: isTotal ? FontWeight.bold : (isSubItem ? FontWeight.w400 : FontWeight.w500),
              color: isTotal 
                  ? const Color(0xFF1F2937) 
                  : (isSubItem ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280)),
            ),
          ),
        ),
        if (amount.isNotEmpty)
          Text(
            amount,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: FontWeight.bold,
              color: isTotal ? const Color(0xFF1F2937) : const Color(0xFF1F2937),
            ),
          ),
      ],
    );
  }

  Widget _buildBottomNavigation(BuildContext context) {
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
            color: Colors.grey.withOpacity(0.1),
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
            // Show payment method info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    _getPaymentIcon(),
                    color: const Color(0xFF6B7280),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _getPaymentMethodText(),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1F2937),
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _handlePayment(context);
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
                  'Proceed to Payment',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handlePayment(BuildContext context) {
    if (paymentMethod == 'minimarket') {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 20),
              Text('Generating payment code...'),
            ],
          ),
        ),
      );

      // Simulate processing delay
      Future.delayed(const Duration(seconds: 2), () {
        // Close loading dialog
        Navigator.of(context).pop();

        // Generate payment code and expiry
        final paymentCode = _generatePaymentCode();
        final expiryDate = _generateExpiryDate();
        final amount = double.parse(totalAmount.replaceAll(RegExp(r'[^\d]'), '')) - 5000; // Remove delivery fee

        // Navigate to minimarket payment screen
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => PaymentMinimarketScreen(
              paymentCode: paymentCode,
              amount: amount,
              expiryDate: expiryDate,
              paket: paket,
            ),
          ),
        );
      });
    } else {
      // Handle other payment methods with simulation
      _handleOtherPayments(context);
    }
  }

  IconData _getPaymentIcon() {
    switch (paymentMethod) {
      case 'minimarket':
        return Icons.store;
      case 'bank_transfer':
        return Icons.account_balance;
      case 'ewallet':
        return Icons.account_balance_wallet;
      case 'qr_payment':
        return Icons.qr_code;
      default:
        return Icons.payment;
    }
  }

  String _getPaymentMethodText() {
    switch (paymentMethod) {
      case 'minimarket':
        return 'Payment via Minimarket (Alfamart)';
      case 'bank_transfer':
        return 'Payment via Bank Transfer (${selectedBankTransfer.isEmpty ? 'Bank not selected' : selectedBankTransfer})';
      case 'ewallet':
        return 'Payment via E-Wallet (${selectedEWallet.isEmpty ? 'E-Wallet not selected' : selectedEWallet})';
      case 'qr_payment':
        return 'Payment via QRIS';
      default:
        return 'Payment method not selected';
    }
  }

  String _getPaymentMethodDisplayName() {
    switch (paymentMethod) {
      case 'minimarket':
        return 'Minimarket (Alfamart, Indomaret)';
      case 'bank_transfer':
        return 'Bank Transfer${selectedBankTransfer.isNotEmpty ? ' - $selectedBankTransfer' : ''}';
      case 'ewallet':
        return 'E-Wallet${selectedEWallet.isNotEmpty ? ' - $selectedEWallet' : ''}';
      case 'qr_payment':
        return 'QRIS';
      default:
        return 'Unknown Payment Method';
    }
  }

  void _handleOtherPayments(BuildContext context) {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text('Memproses pembayaran via ${_getPaymentMethodDisplayName()}...'),
          ],
        ),
      ),
    );

    // Simulate processing delay
    Future.delayed(const Duration(seconds: 2), () {
      // Close loading dialog
      Navigator.of(context).pop();

      // Navigate to success screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => PaymentSuccessScreen(
            paket: paket,
            totalAmount: totalAmount,
            paymentMethod: paymentMethod,
            bankName: selectedBankTransfer.isNotEmpty ? selectedBankTransfer : null,
            eWalletName: selectedEWallet.isNotEmpty ? selectedEWallet : null,
          ),
        ),
      );
    });
  }

  String _getMonthName(int month) {
    const months = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return months[month];
  }
}