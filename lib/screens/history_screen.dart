import 'package:flutter/material.dart';
import '../utils/navigation_helper.dart';

// Model yang lebih lengkap untuk merepresentasikan data riwayat
class HistoryItem {
  final String id;
  final String title;
  final String description;
  final String time;
  final String date;
  final String type; // 'package_change', 'payment', 'installation', etc.
  final bool isNew;
  final Map<String, dynamic>? details; // Additional details for each history item

  HistoryItem({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.date,
    required this.type,
    this.isNew = false,
    this.details,
  });
}

class HistoryScreen extends StatefulWidget {
  final VoidCallback? onBackPressed;

  const HistoryScreen({super.key, this.onBackPressed});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // Data contoh yang lebih lengkap untuk daftar riwayat
  List<HistoryItem> _historyItems = [
    HistoryItem(
      id: '1',
      title: 'Penggantian Paket Berhasil',
      description: 'Paket berhasil diubah dari 10 Mbps ke 20 Mbps',
      time: '9:41',
      date: '20 November 2025',
      type: 'package_change',
      isNew: true,
      details: {
        'oldPackage': 'Speed 10 Mbps',
        'newPackage': 'Speed 20 Mbps',
        'oldPrice': 'Rp 150.000/bulan',
        'newPrice': 'Rp 250.000/bulan',
        'effectiveDate': '20 November 2025',
        'transactionId': 'PKG-2025-001',
      },
    ),
    HistoryItem(
      id: '2',
      title: 'Pembayaran Berhasil',
      description: 'Pembayaran bulan November telah terkonfirmasi',
      time: '9:40',
      date: '19 November 2025',
      type: 'payment',
      isNew: false,
      details: {
        'amount': 'Rp 250.000',
        'paymentMethod': 'Transfer Bank',
        'paymentDate': '19 November 2025',
        'transactionId': 'PAY-2025-045',
        'invoiceNumber': 'INV-2025-11-045',
      },
    ),
    HistoryItem(
      id: '3',
      title: 'Instalasi Berhasil',
      description: 'Instalasi layanan internet FTTH telah selesai',
      time: '14:30',
      date: '15 November 2025',
      type: 'installation',
      isNew: false,
      details: {
        'technician': 'Budi Santoso',
        'installationTime': '15 November 2025, 13:00 - 14:30',
        'location': 'Jl. Merdeka No. 123',
        'ontSerial': 'ONT-2025-1123',
        'status': 'Completed',
      },
    ),
  ];

  // Fungsi untuk membersihkan history
  void _clearHistory() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus Semua History'),
          content: const Text('Apakah Anda yakin ingin menghapus semua riwayat? Tindakan ini tidak dapat dibatalkan.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _historyItems.clear();
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Semua history telah dihapus'),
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

  // Fungsi untuk menampilkan detail history
  void _showHistoryDetail(HistoryItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return _HistoryDetailDialog(historyItem: item);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        title: const Text(
          'History',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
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
              NavigationHelper.safePop(context);
            }
          },
        ),
        actions: [
          if (_historyItems.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all, color: Color(0xFF1F2937)),
              onPressed: _clearHistory,
              tooltip: 'Hapus Semua History',
            ),
        ],
      ),
      body: _historyItems.isEmpty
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
                          'Tap pada item history untuk melihat detail',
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
                    itemCount: _historyItems.length,
                    itemBuilder: (context, index) {
                      final historyItem = _historyItems[index];
                      return _HistoryCard(
                        historyItem: historyItem,
                        onTap: () => _showHistoryDetail(historyItem),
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
                Icons.history,
                size: 60,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Belum Ada History',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'History transaksi dan aktivitas Anda akan muncul di sini',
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

// Widget kustom untuk menampilkan kartu riwayat
class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.historyItem, this.onTap});

  final HistoryItem historyItem;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon berdasarkan tipe history
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getIconBackgroundColor(historyItem.type),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _getIconForType(historyItem.type),
                color: _getIconColor(historyItem.type),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    historyItem.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    historyItem.description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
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
                        '${historyItem.date}, ${historyItem.time}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      if (historyItem.isNew) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'BARU',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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
      case 'package_change':
        return const Color(0xFFEBF8FF);
      case 'payment':
        return const Color(0xFFF0FDF4);
      case 'installation':
        return const Color(0xFFFFF7ED);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'package_change':
        return const Color(0xFF3B82F6);
      case 'payment':
        return const Color(0xFF10B981);
      case 'installation':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF6B7280);
    }
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'package_change':
        return Icons.swap_horiz;
      case 'payment':
        return Icons.payment;
      case 'installation':
        return Icons.engineering;
      default:
        return Icons.info;
    }
  }
}

// Widget dialog untuk menampilkan detail history
class _HistoryDetailDialog extends StatelessWidget {
  const _HistoryDetailDialog({required this.historyItem});

  final HistoryItem historyItem;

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
                    color: _getIconBackgroundColor(historyItem.type),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getIconForType(historyItem.type),
                    color: _getIconColor(historyItem.type),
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
              historyItem.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              historyItem.description,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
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
                    '${historyItem.date} • ${historyItem.time}',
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

            // Close button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B82F6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsSection() {
    switch (historyItem.type) {
      case 'package_change':
        return _buildPackageChangeDetails();
      case 'payment':
        return _buildPaymentDetails();
      case 'installation':
        return _buildInstallationDetails();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPackageChangeDetails() {
    final details = historyItem.details!;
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
            'Detail Perubahan Paket',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Paket Lama', details['oldPackage']),
          _buildDetailRow('Paket Baru', details['newPackage']),
          _buildDetailRow('Harga Lama', details['oldPrice']),
          _buildDetailRow('Harga Baru', details['newPrice']),
          _buildDetailRow('Berlaku Mulai', details['effectiveDate']),
          _buildDetailRow('ID Transaksi', details['transactionId']),
        ],
      ),
    );
  }

  Widget _buildPaymentDetails() {
    final details = historyItem.details!;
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
          _buildDetailRow('Metode', details['paymentMethod']),
          _buildDetailRow('Tanggal', details['paymentDate']),
          _buildDetailRow('ID Transaksi', details['transactionId']),
          _buildDetailRow('No. Invoice', details['invoiceNumber']),
        ],
      ),
    );
  }

  Widget _buildInstallationDetails() {
    final details = historyItem.details!;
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
            'Detail Instalasi',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          _buildDetailRow('Teknisi', details['technician']),
          _buildDetailRow('Waktu', details['installationTime']),
          _buildDetailRow('Lokasi', details['location']),
          _buildDetailRow('Serial ONT', details['ontSerial']),
          _buildDetailRow('Status', details['status']),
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
      case 'package_change':
        return const Color(0xFFEBF8FF);
      case 'payment':
        return const Color(0xFFF0FDF4);
      case 'installation':
        return const Color(0xFFFFF7ED);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _getIconColor(String type) {
    switch (type) {
      case 'package_change':
        return const Color(0xFF3B82F6);
      case 'payment':
        return const Color(0xFF10B981);
      case 'installation':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF6B7280);
    }
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'package_change':
        return Icons.swap_horiz;
      case 'payment':
        return Icons.payment;
      case 'installation':
        return Icons.engineering;
      default:
        return Icons.info;
    }
  }
}
