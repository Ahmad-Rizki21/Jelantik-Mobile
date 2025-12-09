import 'package:flutter/material.dart';

// Model yang lebih lengkap untuk merepresentasikan data pesan
class Message {
  final String id;
  final String title;
  final String content;
  final String time;
  final String date;
  final String type; // 'promotion', 'payment', 'reminder', 'welcome', 'announcement'
  final bool isUnread;
  final Map<String, dynamic>? details; // Additional details for each message

  Message({
    required this.id,
    required this.title,
    required this.content,
    required this.time,
    required this.date,
    required this.type,
    this.isUnread = false,
    this.details,
  });
}

class PesanScreen extends StatefulWidget {
  final VoidCallback? onBackPressed;

  const PesanScreen({super.key, this.onBackPressed});

  @override
  State<PesanScreen> createState() => _PesanScreenState();
}

class _PesanScreenState extends State<PesanScreen> {
  // Data contoh yang lebih lengkap untuk daftar pesan
  List<Message> _messages = [
    Message(
      id: '1',
      title: '🎉 Promo Spesial Untuk Anda!',
      content: 'Hai, kita punya promo buat kamu sobat. Dapatkan kecepatan internet 2x lipat dengan harga yang sama!',
      time: '9:41',
      date: '20 November 2025',
      type: 'promotion',
      isUnread: true,
      details: {
        'promoCode': 'SPEEDUP2X',
        'discount': '50%',
        'validUntil': '30 November 2025',
        'description': 'Upgrade ke paket 20 Mbps dengan harga 10 Mbps selama 3 bulan pertama',
        'terms': 'Berlaku untuk pelanggan existing minimal 6 bulan',
      },
    ),
    Message(
      id: '2',
      title: '⏰ Pengingat Pembayaran',
      content: 'Bulan ini kamu akan jatuh tempo. Segera lakukan pembayaran untuk menghindari pemutusan layanan.',
      time: '9:41',
      date: '20 November 2025',
      type: 'reminder',
      isUnread: true,
      details: {
        'amount': 'Rp 250.000',
        'dueDate': '25 November 2025',
        'invoiceNumber': 'INV-2025-11-046',
        'paymentMethods': 'Transfer Bank, E-Wallet, Minimarket',
      },
    ),
    Message(
      id: '3',
      title: '✅ Pembayaran Berhasil',
      content: 'Pembayaran kamu berhasil terkonfirmasi. Terima kasih telah melakukan pembayaran tepat waktu.',
      time: 'Kemarin',
      date: '19 November 2025',
      type: 'payment',
      isUnread: false,
      details: {
        'amount': 'Rp 250.000',
        'paymentDate': '19 November 2025',
        'paymentMethod': 'Transfer Bank BCA',
        'transactionId': 'PAY-2025-045',
        'period': 'November 2025',
      },
    ),
    Message(
      id: '4',
      title: '👋 Selamat Datang!',
      content: 'Selamat datang di layanan kami! Nikmati internet cepat dan stabil bersama kami.',
      time: '28/10/25',
      date: '28 Oktober 2025',
      type: 'welcome',
      isUnread: false,
      details: {
        'customerName': 'Ahmad Wijaya',
        'packageName': 'Speed 10 Mbps',
        'installationDate': '28 Oktober 2025',
        'customerService': '0812-3456-7890',
      },
    ),
    Message(
      id: '5',
      title: '📢 Pemeliharaan Sistem',
      content: 'Akan ada pemeliharaan sistem pada tanggal yang ditentukan. Layanan mungkin terganggu sementara.',
      time: '2 hari lalu',
      date: '18 November 2025',
      type: 'announcement',
      isUnread: false,
      details: {
        'maintenanceDate': '22 November 2025',
        'startTime': '01:00 WIB',
        'endTime': '05:00 WIB',
        'affectedAreas': 'Jakarta, Tangerang, Bekasi',
        'description': 'Upgrade sistem untuk meningkatkan kualitas layanan',
      },
    ),
  ];

  // Fungsi untuk membersihkan pesan
  void _clearMessages() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus Semua Pesan'),
          content: const Text('Apakah Anda yakin ingin menghapus semua pesan? Tindakan ini tidak dapat dibatalkan.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _messages.clear();
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Semua pesan telah dihapus'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // Fungsi untuk menampilkan detail pesan
  void _showMessageDetail(Message message) {
    // Tandai pesan sebagai telah dibaca
    if (message.isUnread) {
      setState(() {
        final index = _messages.indexWhere((m) => m.id == message.id);
        if (index != -1) {
          _messages[index] = Message(
            id: message.id,
            title: message.title,
            content: message.content,
            time: message.time,
            date: message.date,
            type: message.type,
            isUnread: false,
            details: message.details,
          );
        }
      });
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return _MessageDetailDialog(message: message);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _messages.where((m) => m.isUnread).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        title: Row(
          children: [
            const Text(
              'Pesan',
              style: TextStyle(
                color: Color(0xFF1F2937),
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            if (unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  unreadCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        backgroundColor: const Color(0xFFF0F3FF),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
          onPressed: () {
            if (widget.onBackPressed != null) {
              widget.onBackPressed!();
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
        actions: [
          if (_messages.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all, color: Color(0xFF1F2937)),
              onPressed: _clearMessages,
              tooltip: 'Hapus Semua Pesan',
            ),
        ],
      ),
      body: _messages.isEmpty
          ? _buildEmptyState()
          : Column(
              children: [
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Tap pada pesan untuk melihat detail',
                          style: TextStyle(
                            color: Colors.blue[700],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      return _MessageCard(
                        message: message,
                        onTap: () => _showMessageDetail(message),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(60),
              ),
              child: Icon(
                Icons.mail_outline,
                size: 60,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Belum Ada Pesan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pesan penting dari kami akan muncul di sini',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget kustom untuk menampilkan kartu pesan
class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.message, this.onTap});

  final Message message;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: message.isUnread ? const Color(0xFFEBF5FF) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: message.isUnread
              ? Border.all(color: const Color(0xFF3B82F6), width: 1)
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon berdasarkan tipe pesan
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getIconBackgroundColor(message.type),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _getIconForType(message.type),
                color: _getIconColor(message.type),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          message.title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: message.isUnread ? FontWeight.bold : FontWeight.w600,
                            color: const Color(0xFF1F2937),
                          ),
                        ),
                      ),
                      if (message.isUnread)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message.content,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${message.date}, ${message.time}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Arrow icon
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Color _getIconBackgroundColor(String type) {
    switch (type) {
      case 'promotion':
        return const Color(0xFFFFF7ED);
      case 'payment':
        return const Color(0xFFF0FDF4);
      case 'reminder':
        return const Color(0xFFFFE6E6);
      case 'welcome':
        return const Color(0xFFEBF8FF);
      case 'announcement':
        return const Color(0xFFF3E8FF);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'promotion':
        return const Color(0xFFF59E0B);
      case 'payment':
        return const Color(0xFF10B981);
      case 'reminder':
        return const Color(0xFFEF4444);
      case 'welcome':
        return const Color(0xFF3B82F6);
      case 'announcement':
        return const Color(0xFF8B5CF6);
      default:
        return const Color(0xFF6B7280);
    }
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'promotion':
        return Icons.local_offer;
      case 'payment':
        return Icons.payment;
      case 'reminder':
        return Icons.notifications_active;
      case 'welcome':
        return Icons.waving_hand;
      case 'announcement':
        return Icons.campaign;
      default:
        return Icons.mail;
    }
  }
}

// Widget dialog untuk menampilkan detail pesan
class _MessageDetailDialog extends StatelessWidget {
  const _MessageDetailDialog({required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _getIconBackgroundColor(message.type),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getIconForType(message.type),
                    color: _getIconColor(message.type),
                    size: 24,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  splashRadius: 24,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              message.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),

            // Content
            Text(
              message.content,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),

            // Date and Time
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.access_time, size: 16, color: Color(0xFF6B7280)),
                  const SizedBox(width: 8),
                  Text(
                    '${message.date} • ${message.time}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Details based on type
            _buildDetailsSection(),

            const SizedBox(height: 16),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Tutup'),
                  ),
                ),
                const SizedBox(width: 12),
                if (message.type == 'promotion')
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Kode promo ${message.details!['promoCode']} telah disalin!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Gunakan Promo'),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsSection() {
    switch (message.type) {
      case 'promotion':
        return _buildPromotionDetails();
      case 'payment':
        return _buildPaymentDetails();
      case 'reminder':
        return _buildReminderDetails();
      case 'welcome':
        return _buildWelcomeDetails();
      case 'announcement':
        return _buildAnnouncementDetails();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPromotionDetails() {
    final details = message.details!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF59E0B), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Promo',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Kode Promo', details['promoCode']),
          _buildDetailRow('Diskon', details['discount']),
          _buildDetailRow('Berlaku Hingga', details['validUntil']),
          const SizedBox(height: 8),
          Text(
            details['description'],
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentDetails() {
    final details = message.details!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF10B981), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Pembayaran',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Jumlah', details['amount']),
          _buildDetailRow('Tanggal', details['paymentDate']),
          _buildDetailRow('Metode', details['paymentMethod']),
          _buildDetailRow('Periode', details['period']),
          _buildDetailRow('ID Transaksi', details['transactionId']),
        ],
      ),
    );
  }

  Widget _buildReminderDetails() {
    final details = message.details!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE6E6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFEF4444), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Pengingat',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Jumlah', details['amount']),
          _buildDetailRow('Jatuh Tempo', details['dueDate']),
          _buildDetailRow('No. Invoice', details['invoiceNumber']),
          _buildDetailRow('Metode Pembayaran', details['paymentMethods']),
        ],
      ),
    );
  }

  Widget _buildWelcomeDetails() {
    final details = message.details!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF8FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF3B82F6), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Pelanggan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Nama', details['customerName']),
          _buildDetailRow('Paket', details['packageName']),
          _buildDetailRow('Tanggal Instalasi', details['installationDate']),
          _buildDetailRow('CS', details['customerService']),
        ],
      ),
    );
  }

  Widget _buildAnnouncementDetails() {
    final details = message.details!;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF8B5CF6), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Pemeliharaan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Tanggal', details['maintenanceDate']),
          _buildDetailRow('Waktu', '${details['startTime']} - ${details['endTime']}'),
          _buildDetailRow('Area', details['affectedAreas']),
          const SizedBox(height: 8),
          Text(
            details['description'],
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value ?? '-',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getIconBackgroundColor(String type) {
    switch (type) {
      case 'promotion':
        return const Color(0xFFFFF7ED);
      case 'payment':
        return const Color(0xFFF0FDF4);
      case 'reminder':
        return const Color(0xFFFFE6E6);
      case 'welcome':
        return const Color(0xFFEBF8FF);
      case 'announcement':
        return const Color(0xFFF3E8FF);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'promotion':
        return const Color(0xFFF59E0B);
      case 'payment':
        return const Color(0xFF10B981);
      case 'reminder':
        return const Color(0xFFEF4444);
      case 'welcome':
        return const Color(0xFF3B82F6);
      case 'announcement':
        return const Color(0xFF8B5CF6);
      default:
        return const Color(0xFF6B7280);
    }
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'promotion':
        return Icons.local_offer;
      case 'payment':
        return Icons.payment;
      case 'reminder':
        return Icons.notifications_active;
      case 'welcome':
        return Icons.waving_hand;
      case 'announcement':
        return Icons.campaign;
      default:
        return Icons.mail;
    }
  }
}
