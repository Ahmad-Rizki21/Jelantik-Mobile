import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/screens/main_screen.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final Paket paket;
  final String totalAmount;
  final String paymentMethod;
  final String? paymentCode;
  final String? bankName;
  final String? eWalletName;

  const PaymentSuccessScreen({
    super.key,
    required this.paket,
    required this.totalAmount,
    required this.paymentMethod,
    this.paymentCode,
    this.bankName,
    this.eWalletName,
  }); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Payment Success',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildSuccessAnimation(),
            const SizedBox(height: 32),
            _buildSuccessMessage(),
            const SizedBox(height: 32),
            _buildPaymentInfo(),
            const SizedBox(height: 32),
            _buildOrderSummary(),
            const SizedBox(height: 40),
            _buildActionButtons(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessAnimation() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: const Color(0xFF10B981).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.check_circle,
        color: Color(0xFF10B981),
        size: 80,
      ),
    );
  }

  Widget _buildSuccessMessage() {
    return Column(
      children: [
        const Text(
          'Payment Successful!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Your payment has been processed successfully',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          'via ${_getPaymentMethodDisplayName()}',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[500],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentInfo() {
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
              Icon(
                _getPaymentIcon(),
                color: const Color(0xFF6B7280),
                size: 20,
              ),
              const SizedBox(width: 12),
              const Text(
                'Payment Details',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildPaymentDetailRow('Payment Method', _getPaymentMethodDisplayName()),
          if (paymentCode != null) ...[
            const SizedBox(height: 12),
            _buildPaymentDetailRow('Payment Code', paymentCode!),
          ],
          if (bankName != null) ...[
            const SizedBox(height: 12),
            _buildPaymentDetailRow('Bank', bankName!),
          ],
          if (eWalletName != null) ...[
            const SizedBox(height: 12),
            _buildPaymentDetailRow('E-Wallet', eWalletName!),
          ],
          const SizedBox(height: 12),
          _buildPaymentDetailRow('Amount', totalAmount),
        ],
      ),
    );
  }

  Widget _buildPaymentDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
      ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F2937),
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildOrderSummary() {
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
            'Order Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          _buildOrderRow('${paket.title} - ${paket.speed}', totalAmount),
          const SizedBox(height: 8),
          _buildOrderRow('Delivery Fee', 'Rp 5.000'),
          const Divider(height: 24),
          _buildOrderRow(
            'Total Paid',
            'IDR ${totalAmount.replaceAll(RegExp(r'[^\d]'), '')}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderRow(String label, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? const Color(0xFF1F2937) : const Color(0xFF6B7280),
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            amount,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: FontWeight.bold,
              color: isTotal ? const Color(0xFF10B981) : const Color(0xFF1F2937),
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              // Navigate to home or main screen
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const MainScreen()),
                (Route<dynamic> route) => false,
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
              'Back to Home',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: () {
              // Navigate to transaction history
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Transaction history feature coming soon!'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF3B82F6),
              side: const BorderSide(color: Color(0xFF3B82F6)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'View Transaction History',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _getPaymentMethodDisplayName() {
    switch (paymentMethod) {
      case 'minimarket':
        return 'Minimarket (Alfamart, Indomaret)';
      case 'bank_transfer':
        return 'Bank Transfer${bankName != null ? ' - $bankName' : ''}';
      case 'ewallet':
        return 'E-Wallet${eWalletName != null ? ' - $eWalletName' : ''}';
      case 'qr_payment':
        return 'QRIS';
      default:
        return 'Unknown Payment Method';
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
}