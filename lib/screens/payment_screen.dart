import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:flutter_application_1/screens/order_summary_screen.dart';
import 'package:flutter_application_1/screens/payment_help_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Paket paket;
  final String totalAmount;

  const PaymentScreen({
    super.key,
    required this.paket,
    required this.totalAmount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedPaymentMethod = 'minimarket';
  String selectedBankTransfer = '';
  String selectedEWallet = '';
  bool isExpanded = false;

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
          'Payment',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderSummary(),
            const SizedBox(height: 32),
            _buildPaymentMethod(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary() {
    final orderPrice = double.parse(widget.totalAmount.replaceAll(RegExp(r'[^\d]'), ''));
    final deliveryFee = 5000;
    final totalPrice = orderPrice + deliveryFee;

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
            'Your Order',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          _buildOrderRow('Order', 'Rp ${orderPrice.toStringAsFixed(0)}'),
          const SizedBox(height: 8),
          _buildOrderRow('Delivery', 'Rp ${deliveryFee.toStringAsFixed(0)}'),
          const Divider(height: 24, color: Color(0xFFE5E7EB)),
          _buildOrderRow(
            'Summary',
            'Rp ${totalPrice.toStringAsFixed(0)}',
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
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isTotal ? const Color(0xFF1F2937) : const Color(0xFF6B7280),
          ),
        ),
        Container(
          padding: isTotal ? const EdgeInsets.symmetric(horizontal: 12, vertical: 4) : null,
          decoration: isTotal
              ? BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF3B82F6)),
                )
              : null,
          child: Text(
            amount,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: FontWeight.bold,
              color: isTotal ? const Color(0xFF3B82F6) : const Color(0xFF1F2937),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethod() {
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
            'Payment Method',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 20),
          _buildPaymentOption(
            'minimarket',
            'Minimarket',
            Icons.store,
            widget: _buildMinimarketOption(),
          ),
          const SizedBox(height: 16),
          _buildPaymentOption(
            'bank_transfer',
            'Bank Transfer',
            Icons.account_balance,
            widget: _buildBankTransferOptions(),
          ),
          const SizedBox(height: 16),
          _buildPaymentOption(
            'ewallet',
            'E-Wallet',
            Icons.account_balance_wallet,
            widget: _buildEWalletOptions(),
          ),
          const SizedBox(height: 16),
          _buildPaymentOption(
            'qr_payment',
            'QR Payments',
            Icons.qr_code,
            widget: _buildQRPaymentOptions(),
          ),
          const SizedBox(height: 24),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PaymentHelpScreen(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF3B82F6).withOpacity(0.2),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.help_outline,
                    color: Color(0xFF3B82F6),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Ada masalah? Klik disini',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF3B82F6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: const Color(0xFF3B82F6).withOpacity(0.7),
                    size: 12,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String value, String title, IconData icon, {Widget? widget}) {
    final isSelected = selectedPaymentMethod == value;
    
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              selectedPaymentMethod = value;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF3B82F6).withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? const Color(0xFF3B82F6) : const Color(0xFFE5E7EB),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Radio<String>(
                  value: value,
                  groupValue: selectedPaymentMethod,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedPaymentMethod = newValue!;
                    });
                  },
                  activeColor: const Color(0xFF3B82F6),
                ),
                const SizedBox(width: 12),
                Icon(icon, color: const Color(0xFF6B7280)),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (isSelected && widget != null) ...[
          const SizedBox(height: 16),
          widget,
        ],
      ],
    );
  }

  Widget _buildMinimarketOption() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Icon(Icons.store, color: Color(0xFF6B7280)),
          ),
          const SizedBox(width: 12),
          const Text(
            'Alfamart',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBankTransferOptions() {
    final banks = [
      {'name': 'BJB', 'logo': 'bank_bjb'},
      {'name': 'BRI', 'logo': 'bank_bri'},
      {'name': 'BNI', 'logo': 'bank_bni'},
      {'name': 'BCA', 'logo': 'bank_bca'},
      {'name': 'BSI', 'logo': 'bank_bsi'},
      {'name': 'Permata', 'logo': 'permata_bank'},
      {'name': 'CIMB Niaga', 'logo': 'cimb_niaga'},
      {'name': 'Mandiri', 'logo': 'mandiri'},
      {'name': 'Other Banks', 'logo': 'other_banks'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2.5,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: banks.length,
        itemBuilder: (context, index) {
          final bank = banks[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedBankTransfer = bank['name']!;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                color: selectedBankTransfer == bank['name'] 
                    ? const Color(0xFF3B82F6).withOpacity(0.1)
                    : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selectedBankTransfer == bank['name']
                      ? const Color(0xFF3B82F6)
                      : const Color(0xFFE5E7EB),
                ),
              ),
              child: Center(
                child: Text(
                  bank['name']!,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: selectedBankTransfer == bank['name']
                        ? const Color(0xFF3B82F6)
                        : const Color(0xFF6B7280),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEWalletOptions() {
    final ewallets = [
      {'name': 'DANA', 'logo': 'dana'},
      {'name': 'OVO', 'logo': 'ovo'},
      {'name': 'GoPay', 'logo': 'gopay'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: ewallets.map((ewallet) {
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedEWallet = ewallet['name']!;
                });
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedEWallet == ewallet['name'] 
                      ? const Color(0xFF3B82F6).withOpacity(0.1)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selectedEWallet == ewallet['name']
                        ? const Color(0xFF3B82F6)
                        : const Color(0xFFE5E7EB),
                  ),
                ),
                child: Center(
                  child: Text(
                    ewallet['name']!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: selectedEWallet == ewallet['name']
                          ? const Color(0xFF3B82F6)
                          : const Color(0xFF6B7280),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildQRPaymentOptions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Icon(Icons.qr_code, color: Color(0xFF6B7280)),
          ),
          const SizedBox(width: 12),
          const Text(
            'QRIS',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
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
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderSummaryScreen(
                    paket: widget.paket,
                    totalAmount: widget.totalAmount,
                    paymentMethod: selectedPaymentMethod,
                    selectedBankTransfer: selectedBankTransfer,
                    selectedEWallet: selectedEWallet,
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
              'Pay Now',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}