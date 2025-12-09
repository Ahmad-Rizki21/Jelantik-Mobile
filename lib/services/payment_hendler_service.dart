import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/xendit_payment_service.dart';
import 'package:flutter_application_1/models/paket_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_application_1/screens/payment_minimarket_screen.dart';

class PaymentHandler {
  static final XenditPaymentService _xenditService = XenditPaymentService();

  // Proses payment berdasarkan metode yang dipilih
  static Future<bool> processPayment({
    required BuildContext context,
    required Paket paket,
    required String totalAmount,
    required String paymentMethod,
    String? selectedBankTransfer,
    String? selectedEWallet,
    String customerEmail = 'customer@example.com',
    String customerName = 'Customer Name',
  }) async {
    try {
      _showLoadingDialog(context);

      final amount = double.parse(totalAmount.replaceAll(RegExp(r'[^\d]'), ''));
      final externalId = 'JELANTIK-${DateTime.now().millisecondsSinceEpoch}';
      final description = 'Pembayaran paket internet ${paket.title} - ${paket.speed}';

      Map<String, dynamic>? result;

      switch (paymentMethod) {
        case 'minimarket':
          result = await _processRetailOutletPayment(
            externalId: externalId,
            amount: amount,
            customerName: customerName,
          );
          break;

        case 'bank_transfer':
          if (selectedBankTransfer != null && selectedBankTransfer.isNotEmpty) {
            result = await _processBankTransferPayment(
              externalId: externalId,
              amount: amount,
              bankName: selectedBankTransfer,
              customerName: customerName,
            );
          }
          break;

        case 'ewallet':
          if (selectedEWallet != null && selectedEWallet.isNotEmpty) {
            result = await _processEWalletPayment(
              externalId: externalId,
              amount: amount,
              ewalletName: selectedEWallet,
              customerName: customerName,
            );
          }
          break;

        case 'qr_payment':
          result = await _processQRPayment(
            externalId: externalId,
            amount: amount,
          );
          break;

        default:
          result = await _processInvoicePayment(
            externalId: externalId,
            amount: amount,
            customerEmail: customerEmail,
            description: description,
          );
      }

      Navigator.of(context).pop(); // Close loading dialog

      if (result != null) {
        await _handlePaymentResult(context, result, paymentMethod);
        return true;
      } else {
        _showErrorDialog(context, 'Gagal memproses pembayaran. Silakan coba lagi.');
        return false;
      }
    } catch (e) {
      Navigator.of(context).pop(); // Close loading dialog
      _showErrorDialog(context, 'Terjadi kesalahan: $e');
      return false;
    }
  }

  // Process Retail Outlet Payment (Minimarket)
  static Future<Map<String, dynamic>?> _processRetailOutletPayment({
    required String externalId,
    required double amount,
    required String customerName,
  }) async {
    return await _xenditService.createRetailOutletPayment(
      externalId: externalId,
      retailOutletName: 'ALFAMART',
      name: customerName,
      amount: amount,
    );
  }

  // Process Bank Transfer Payment
  static Future<Map<String, dynamic>?> _processBankTransferPayment({
    required String externalId,
    required double amount,
    required String bankName,
    required String customerName,
  }) async {
    final bankCode = _xenditService.getBankCode(bankName);
    return await _xenditService.createVirtualAccount(
      externalId: externalId,
      bankCode: bankCode,
      name: customerName,
      amount: amount,
    );
  }

  // Process E-Wallet Payment
  static Future<Map<String, dynamic>?> _processEWalletPayment({
    required String externalId,
    required double amount,
    required String ewalletName,
    required String customerName,
  }) async {
    final channelCode = _xenditService.getEWalletChannelCode(ewalletName);
    
    Map<String, dynamic>? channelProperties;
    if (ewalletName.toUpperCase() == 'OVO') {
      channelProperties = {
        'mobile_number': '+6281234567890', // Nomor mobile customer
      };
    }

    return await _xenditService.createEWalletCharge(
      referenceId: externalId,
      currency: 'IDR',
      amount: amount,
      checkoutMethod: 'ONE_TIME_PAYMENT',
      channelCode: channelCode,
      channelProperties: channelProperties,
    );
  }

  // Process QR Payment
  static Future<Map<String, dynamic>?> _processQRPayment({
    required String externalId,
    required double amount,
  }) async {
    return await _xenditService.createQRCode(
      externalId: externalId,
      type: 'DYNAMIC',
      callbackUrl: 'https://yourapp.com/qr_callback',
      amount: amount,
    );
  }

  // Process Invoice Payment (fallback)
  static Future<Map<String, dynamic>?> _processInvoicePayment({
    required String externalId,
    required double amount,
    required String customerEmail,
    required String description,
  }) async {
    return await _xenditService.createInvoice(
      externalId: externalId,
      amount: amount,
      payerEmail: customerEmail,
      description: description,
    );
  }

  // Handle payment result
  static Future<void> _handlePaymentResult(
    BuildContext context,
    Map<String, dynamic> result,
    String paymentMethod,
  ) async {
    String message = '';
    String? actionUrl;

    switch (paymentMethod) {
      case 'minimarket':
      // Ambil semua data yang diperlukan dari hasil
      final String paymentCode = result['payment_code'];
      // Ambil 'expected_amount' dari Xendit
      final double amount = (result['expected_amount'] as num).toDouble(); 
      // Ubah string tanggal menjadi objek DateTime
      final DateTime expiryDate = DateTime.parse(result['expiration_date']);

      // Navigasi ke halaman instruksi, BUKAN dialog
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => PaymentMinimarketScreen(
            paymentCode: paymentCode,
            amount: amount,
            expiryDate: expiryDate,
          ),
        ),
      );
      break;

      case 'bank_transfer':
        final accountNumber = result['account_number'];
        final bankCode = result['bank_code'];
        final amount = result['expected_amount'];
        message = 'Virtual Account: $accountNumber\nBank: $bankCode\nJumlah: Rp $amount';
        break;

      case 'ewallet':
        actionUrl = result['actions']?['desktop_web_checkout_url'] ?? 
                   result['actions']?['mobile_web_checkout_url'];
        message = 'Silakan lanjutkan pembayaran melalui aplikasi e-wallet Anda';
        break;

      case 'qr_payment':
        final qrString = result['qr_string'];
        message = 'Scan QR Code untuk melakukan pembayaran\nQR: $qrString';
        break;

      default:
        actionUrl = result['invoice_url'];
        message = 'Silakan lanjutkan pembayaran melalui link yang disediakan';
    }

    await _showPaymentResultDialog(context, message, actionUrl);
  }

  // Show loading dialog
  static void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 20),
              Text('Memproses pembayaran...'),
            ],
          ),
        );
      },
    );
  }

  // Show error dialog
  static void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Show payment result dialog
  static Future<void> _showPaymentResultDialog(
    BuildContext context,
    String message,
    String? actionUrl,
  ) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Pembayaran Dibuat'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message),
              if (actionUrl != null) ...[
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    final uri = Uri.parse(actionUrl);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                  },
                  child: const Text('Lanjutkan Pembayaran'),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Check payment status
  static Future<Map<String, dynamic>?> checkPaymentStatus(
    String paymentId,
    String paymentType,
  ) async {
    return await _xenditService.getPaymentStatus(paymentId, paymentType);
  }
}