import 'dart:convert';
import 'package:http/http.dart' as http;

class XenditPaymentService {
  static const String _baseUrl = 'https://api.xendit.co';
  // PERBAIKAN: Kunci rahasia tidak boleh di-hardcode.
  // Sebaiknya gunakan environment variables (misalnya dengan package flutter_dotenv)
  // untuk keamanan. Untuk saat ini, kita biarkan sebagai placeholder.
  static const String _secretKey = String.fromEnvironment('XENDIT_SECRET_KEY',
      defaultValue: 'YOUR_XENDIT_SECRET_KEY');

  // Headers untuk authentication
  Map<String, String> get _headers => {
    'Authorization': 'Basic ${base64Encode(utf8.encode('$_secretKey:'))}',
    'Content-Type': 'application/json',
  };

  // Create Invoice untuk pembayaran
  Future<Map<String, dynamic>?> createInvoice({
    required String externalId,
    required double amount,
    required String payerEmail,
    required String description,
    String currency = 'IDR',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/v2/invoices'),
        headers: _headers,
        body: jsonEncode({
          'external_id': externalId,
          'amount': amount,
          'payer_email': payerEmail,
          'description': description,
          'currency': currency,
          'invoice_duration': 86400, // 24 jam
          'success_redirect_url': 'https://yourapp.com/success',
          'failure_redirect_url': 'https://yourapp.com/failure',
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        print('Error creating invoice: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception creating invoice: $e');
      return null;
    }
  }

  // Create QR Code untuk QRIS
  Future<Map<String, dynamic>?> createQRCode({
    required String externalId,
    required String type,
    required String callbackUrl,
    required double amount,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/v2/qr_codes'),
        headers: _headers,
        body: jsonEncode({
          'external_id': externalId,
          'type': type,
          'callback_url': callbackUrl,
          'amount': amount,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        print('Error creating QR code: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception creating QR code: $e');
      return null;
    }
  }

  // Create Virtual Account untuk Bank Transfer
  Future<Map<String, dynamic>?> createVirtualAccount({
    required String externalId,
    required String bankCode,
    required String name,
    required double amount,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/v2/virtual_accounts'),
        headers: _headers,
        body: jsonEncode({
          'external_id': externalId,
          'bank_code': bankCode,
          'name': name,
          'expected_amount': amount,
          'is_closed': true,
          'expiration_date':
              DateTime.now().add(const Duration(days: 1)).toIso8601String(),
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        print('Error creating virtual account: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception creating virtual account: $e');
      return null;
    }
  }

  // Create E-Wallet Charge
  Future<Map<String, dynamic>?> createEWalletCharge({
    required String referenceId,
    required String currency,
    required double amount,
    required String checkoutMethod,
    required String channelCode,
    Map<String, dynamic>? channelProperties,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/ewallets/charges'),
        headers: _headers,
        body: jsonEncode({
          'reference_id': referenceId,
          'currency': currency,
          'amount': amount,
          'checkout_method': checkoutMethod,
          'channel_code': channelCode,
          'channel_properties': channelProperties,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        print('Error creating e-wallet charge: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception creating e-wallet charge: $e');
      return null;
    }
  }

  // Create Retail Outlet Payment (Minimarket)
  Future<Map<String, dynamic>?> createRetailOutletPayment({
    required String externalId,
    required String retailOutletName,
    required String name,
    required double amount,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/fixed_payment_code'),
        headers: _headers,
        body: jsonEncode({
          'external_id': externalId,
          'retail_outlet_name': retailOutletName,
          'name': name,
          'expected_amount': amount,
          'payment_code': externalId,
          'expiration_date': DateTime.now().add(const Duration(days: 1)).toIso8601String(),
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        print('Error creating retail outlet payment: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception creating retail outlet payment: $e');
      return null;
    }
  }

  // Get payment status
  Future<Map<String, dynamic>?> getPaymentStatus(String paymentId, String paymentType) async {
    try {
      String endpoint = '';
      switch (paymentType) {
        case 'invoice':
          endpoint = '/v2/invoices/$paymentId';
          break;
        case 'virtual_account':
          endpoint = '/v2/virtual_accounts/$paymentId';
          break;
        case 'ewallet':
          endpoint = '/ewallets/charges/$paymentId';
          break;
        case 'qr_code':
          endpoint = '/v2/qr_codes/$paymentId';
          break;
        case 'retail_outlet':
          endpoint = '/fixed_payment_code/$paymentId';
          break;
        default:
          print('Invalid paymentType: $paymentType');
          return null;
      }

      final response = await http.get(
        Uri.parse('$_baseUrl$endpoint'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('Error getting payment status: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception getting payment status: $e');
      return null;
    }
  }

  // Helper method untuk mendapatkan bank code berdasarkan nama bank
  String getBankCode(String bankName) {
    switch (bankName.toUpperCase()) {
      case 'BJB':
        return 'BJB';
      case 'BRI':
        return 'BRI';
      case 'BNI':
        return 'BNI';
      case 'BCA':
        return 'BCA';
      case 'BSI':
        return 'BSI';
      case 'PERMATA':
        return 'PERMATA';
      case 'CIMB NIAGA':
        return 'CIMB';
      case 'MANDIRI':
        return 'MANDIRI';
      default:
        return 'MANDIRI'; // Default
    }
  }

  // Helper method untuk mendapatkan e-wallet channel code
  String getEWalletChannelCode(String ewalletName) {
    switch (ewalletName.toUpperCase()) {
      case 'DANA':
        return 'ID_DANA';
      case 'OVO':
        return 'ID_OVO';
      case 'GOPAY':
        return 'ID_GOPAY';
      case 'SHOPEEPAY':
        return 'ID_SHOPEEPAY';
      default:
        return 'ID_OVO'; // Default
    }
  }

  // Helper method untuk mendapatkan retail outlet name untuk minimarket
  String getRetailOutletName(String minimarketName) {
    switch (minimarketName.toUpperCase()) {
      case 'ALFAMART':
        return 'ALFAMART';
      default:
        return 'ALFAMART'; // Default
    }
  }
}