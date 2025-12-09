import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';

// Model untuk ticket
class SupportTicket {
  final String id;
  final String title;
  final String description;
  final String category;
  final String subCategory;
  final String severity;
  final String status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? assignedTechnician;
  final String? estimatedResolution;
  final String? resolutionNotes;
  final List<String>? attachments;
  final double? latitude;
  final double? longitude;

  SupportTicket({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.subCategory,
    required this.severity,
    this.status = 'Open',
    required this.createdAt,
    this.updatedAt,
    this.assignedTechnician,
    this.estimatedResolution,
    this.resolutionNotes,
    this.attachments,
    this.latitude,
    this.longitude,
  });
}

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<SupportTicket> _tickets = [];
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  final Map<String, List<String>> _categorySubCategories = {
    'Cable Issue': [
      'Fiber Cable Cut',
      'Cable Damage',
      'Connector Issue',
      'Cable Loose',
    ],
    'Device Issue': [
      'ONT Not Working',
      'Router Not Working',
      'Power Supply Issue',
      'Device Overheating',
      'Configuration Problem',
    ],
    'Network Issue': [
      'No Internet Connection',
      'Slow Speed',
      'Intermittent Connection',
      'DNS Issue',
      'High Latency',
    ],
    'Authentication Issue': [
      'WiFi Password Issue',
      'Login Failed',
      'MAC Address Issue',
      'Account Locked',
    ],
    'Billing Issue': [
      'Payment Failed',
      'Invoice Problem',
      'Package Change Request',
      'Service Suspension',
    ],
    'Installation Issue': [
      'New Installation',
      'Relocation Request',
      'Upgrade Request',
      'Decommission Request',
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadSampleTickets();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _loadSampleTickets() {
    setState(() {
      _tickets.addAll([
        SupportTicket(
          id: 'TK-2025-001',
          title: 'Internet mati total',
          description:
              'Internet tidak bisa diakses sejak jam 14:00, lampu indicator ONT merah semua',
          category: 'Device Issue',
          subCategory: 'ONT Not Working',
          severity: 'High',
          status: 'In Progress',
          createdAt: DateTime.now().subtract(const Duration(hours: 3)),
          updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
          assignedTechnician: 'Budi Santoso',
          estimatedResolution: 'Hari ini, 18:00 WIB',
        ),
        SupportTicket(
          id: 'TK-2025-002',
          title: 'Speed sangat lambat',
          description:
              'Internet masih bisa diakses tapi kecepatan hanya 1 Mbps padahal paket 10 Mbps',
          category: 'Network Issue',
          subCategory: 'Slow Speed',
          severity: 'Medium',
          status: 'Open',
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        ),
      ]);
    });
  }

  void _showCreateTicketDialog() {
    showDialog(
      context: context,
      builder: (context) => _CreateTicketDialog(
        categorySubCategories: _categorySubCategories,
        onCreateTicket: _createTicket,
      ),
    );
  }

  void _createTicket({
    required String title,
    required String description,
    required String category,
    required String subCategory,
    required String severity,
    required List<String> attachments,
  }) {
    final newTicket = SupportTicket(
      id: 'TK-2025-${(_tickets.length + 1).toString().padLeft(3, '0')}',
      title: title,
      description: description,
      category: category,
      subCategory: subCategory,
      severity: severity,
      createdAt: DateTime.now(),
      attachments: attachments,
    );

    setState(() {
      _tickets.insert(0, newTicket);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ticket berhasil dibuat'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showTicketDetail(SupportTicket ticket) {
    showDialog(
      context: context,
      builder: (context) => _TicketDetailDialog(ticket: ticket),
    );
  }

  Future<void> _launchWhatsApp() async {
    const phoneNumber = '+6282223616884'; // Nomor WhatsApp CS
    final message = Uri.encodeComponent(
        'Halo, saya butuh bantuan untuk layanan internet Jelantik.');
    final whatsappUrl = 'https://wa.me/$phoneNumber?text=$message';

    try {
      if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
        await launchUrl(
          Uri.parse(whatsappUrl),
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tidak dapat membuka WhatsApp'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        title: const Text(
          'Layanan Pelanggan',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: const Color(0xFFF0F3FF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF3B82F6),
          unselectedLabelColor: const Color(0xFF6B7280),
          indicatorColor: const Color(0xFF3B82F6),
          tabs: const [
            Tab(
              icon: Icon(Icons.support_agent),
              text: 'Customer Support',
            ),
            Tab(
              icon: Icon(Icons.confirmation_number),
              text: 'Ticket Saya',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCustomerSupportTab(),
          _buildTicketsTab(),
        ],
      ),
    );
  }

  Widget _buildCustomerSupportTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Emergency Contact
          _buildEmergencySection(),

          const SizedBox(height: 24),

          // Quick Actions
          _buildQuickActions(),

          const SizedBox(height: 24),

          // Contact Methods
          _buildContactMethods(),
        ],
      ),
    );
  }

  Widget _buildEmergencySection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red[400]!, Colors.red[600]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.wifi, color: Colors.white, size: 28),
              SizedBox(width: 12),
              Text(
                'Layanan Gangguan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Internet mati total? Hubungi kami segera:',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.phone, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              const Text(
                '0822-2361-6884',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _launchWhatsApp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.red[600],
                ),
                child: const Text('WhatsApp'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: [
            _buildActionCard(
              icon: Icons.report_problem,
              title: 'Laporkan\nMasalah',
              subtitle: 'Buat ticket',
              color: Colors.orange[600]!,
              onTap: _showCreateTicketDialog,
            ),
            _buildActionCard(
              icon: Icons.speed,
              title: 'Speed\nTest',
              subtitle: 'Cek kecepatan',
              color: Colors.blue[600]!,
              onTap: () {
                Navigator.pushNamed(context, '/speed_test');
              },
            ),
            _buildActionCard(
              icon: Icons.history,
              title: 'Riwayat\nTicket',
              subtitle: 'Lihat semua',
              color: Colors.green[600]!,
              onTap: () {
                _tabController.animateTo(1);
              },
            ),
            _buildActionCard(
              icon: WiFiSettings.wifi,
              title: 'Router/\nONT',
              subtitle: 'Pengaturan',
              color: Colors.purple[600]!,
              onTap: () {
                Navigator.pushNamed(context, '/router_setup');
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hubungi Kami',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        _buildContactCard(
          icon: Icons.message,
          title: 'WhatsApp',
          description: '+62 822-2361-6884\nResponse time: 1-2 hours',
          color: Colors.green[500]!,
          onTap: _launchWhatsApp,
        ),
        const SizedBox(height: 12),
        _buildContactCard(
          icon: Icons.email,
          title: 'Email Support',
          description: 'support@jelantik.com\nResponse time: 24 hours',
          color: Colors.blue[600]!,
        ),
      ],
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                Icons.arrow_forward_ios,
                color: color,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketsTab() {
    return Column(
      children: [
        // Header with create button
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Ticket Saya (${_tickets.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _showCreateTicketDialog,
                icon: const Icon(Icons.add),
                label: const Text('Buat Ticket'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B82F6),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),

        // Tickets list
        Expanded(
          child: _tickets.isEmpty
              ? _buildEmptyTicketsState()
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: _tickets.length,
                  itemBuilder: (context, index) {
                    final ticket = _tickets[index];
                    return _TicketCard(
                      ticket: ticket,
                      onTap: () => _showTicketDetail(ticket),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyTicketsState() {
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
                Icons.confirmation_number,
                size: 60,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Belum Ada Ticket',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Buat ticket pertama Anda untuk melaporkan masalah',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _showCreateTicketDialog,
              icon: const Icon(Icons.add),
              label: const Text('Buat Ticket Pertama'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3B82F6),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget untuk ticket card
class _TicketCard extends StatelessWidget {
  const _TicketCard({
    required this.ticket,
    this.onTap,
  });

  final SupportTicket ticket;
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    ticket.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ),
                _StatusBadge(status: ticket.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              ticket.description,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _SeverityBadge(severity: ticket.severity),
                const SizedBox(width: 8),
                _CategoryBadge(category: ticket.category),
                const Spacer(),
                Text(
                  '${ticket.id} • ${_formatTime(ticket.createdAt)}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} menit lalu';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} jam lalu';
    } else {
      return '${difference.inDays} hari lalu';
    }
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    switch (status) {
      case 'Open':
        color = Colors.blue;
        text = 'Open';
        break;
      case 'In Progress':
        color = Colors.orange;
        text = 'In Progress';
        break;
      case 'Resolved':
        color = Colors.green;
        text = 'Resolved';
        break;
      case 'Closed':
        color = Colors.grey;
        text = 'Closed';
        break;
      default:
        color = Colors.grey;
        text = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SeverityBadge extends StatelessWidget {
  const _SeverityBadge({required this.severity});

  final String severity;

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    switch (severity) {
      case 'Low':
        color = Colors.green;
        text = 'Low';
        break;
      case 'Medium':
        color = Colors.orange;
        text = 'Medium';
        break;
      case 'High':
        color = Colors.red;
        text = 'High';
        break;
      case 'Critical':
        color = Colors.red[900]!;
        text = 'Critical';
        break;
      default:
        color = Colors.grey;
        text = severity;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        category,
        style: const TextStyle(
          color: Color(0xFF6B7280),
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// Dialog untuk membuat ticket baru
class _CreateTicketDialog extends StatefulWidget {
  const _CreateTicketDialog({
    required this.categorySubCategories,
    required this.onCreateTicket,
  });

  final Map<String, List<String>> categorySubCategories;
  final Function({
    required String title,
    required String description,
    required String category,
    required String subCategory,
    required String severity,
    required List<String> attachments,
  }) onCreateTicket;

  @override
  State<_CreateTicketDialog> createState() => _CreateTicketDialogState();
}

class _CreateTicketDialogState extends State<_CreateTicketDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final List<String> _attachments = [];
  final List<XFile> _selectedFiles = [];
  final ImagePicker _imagePicker = ImagePicker();

  String _selectedCategory = 'Cable Issue';
  String _selectedSubCategory = 'Fiber Cable Cut';
  String _selectedSeverity = 'Medium';
  bool _isCreating = false;
  bool _isTitleValid = false;
  bool _isDescriptionValid = false;

  @override
  void initState() {
    super.initState();
    _selectedSubCategory =
        widget.categorySubCategories[_selectedCategory]!.first;

    // Add listeners for real-time validation
    _titleController.addListener(() {
      setState(() {
        _isTitleValid = _titleController.text.trim().isNotEmpty &&
            _titleController.text.trim().length >= 5;
      });
    });

    _descriptionController.addListener(() {
      setState(() {
        _isDescriptionValid = _descriptionController.text.trim().isNotEmpty &&
            _descriptionController.text.trim().length >= 20;
      });
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickAttachment() async {
    try {
      // Check and request permissions
      await _requestPermissions();

      // Show options for picking file
      if (!mounted) return;

      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle bar
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Header
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Pilih File',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),

                  // Options
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.blue),
                    ),
                    title: const Text('Kamera'),
                    subtitle: const Text('Ambil foto atau video'),
                    onTap: () {
                      Navigator.of(context).pop();
                      _pickFromCamera();
                    },
                  ),

                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child:
                          const Icon(Icons.photo_library, color: Colors.green),
                    ),
                    title: const Text('Galeri'),
                    subtitle: const Text('Pilih foto atau video dari galeri'),
                    onTap: () {
                      Navigator.of(context).pop();
                      _pickFromGallery();
                    },
                  ),

                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child:
                          const Icon(Icons.folder_open, color: Colors.orange),
                    ),
                    title: const Text('File Dokumen'),
                    subtitle: const Text('Pilih file (PDF, DOC, etc.)'),
                    onTap: () {
                      Navigator.of(context).pop();
                      _pickDocument();
                    },
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error picking file: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _requestPermissions() async {
    // For simplicity, we'll let the plugins handle permissions internally
    // ImagePicker and FilePicker will request permissions as needed
    // This avoids the permission_handler plugin issues
  }

  Future<void> _pickFromCamera() async {
    try {
      // Show options for camera
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Pilih dari Kamera',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_camera, color: Colors.blue),
                    title: const Text('Foto'),
                    onTap: () async {
                      Navigator.of(context).pop();
                      final XFile? image = await _imagePicker.pickImage(
                        source: ImageSource.camera,
                        imageQuality: 80,
                        maxWidth: 1920,
                        maxHeight: 1080,
                      );
                      if (image != null) {
                        _addFile(image);
                      }
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.videocam, color: Colors.red),
                    title: const Text('Video'),
                    onTap: () async {
                      Navigator.of(context).pop();
                      final XFile? video = await _imagePicker.pickVideo(
                        source: ImageSource.camera,
                        maxDuration: const Duration(minutes: 2),
                      );
                      if (video != null) {
                        _addFile(video);
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error accessing camera: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final XFile? file = await _imagePicker.pickMedia();
      if (file != null) {
        _addFile(file);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error accessing gallery: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _pickDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'doc',
          'docx',
          'txt',
          'jpg',
          'jpeg',
          'png',
          'mp4',
          'mov',
          'avi'
        ],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final file = result.files.single;
        final xFile = XFile(file.path!);
        _addFile(xFile);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error picking document: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _addFile(XFile file) async {
    // Check file size (max 10MB)
    final fileSize = await file.length();
    const maxFileSize = 10 * 1024 * 1024; // 10MB

    if (fileSize > maxFileSize) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text('File terlalu besar. Maksimal ukuran file adalah 10MB'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    // Check if we already have 5 files
    if (_selectedFiles.length >= 5) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Maksimal 5 file yang dapat dilampirkan'),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    setState(() {
      _selectedFiles.add(file);
      _attachments.add(file.name);
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${file.name} berhasil ditambahkan'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _removeAttachment(int index) {
    setState(() {
      _selectedFiles.removeAt(index);
      _attachments.removeAt(index);
    });
  }

  void _submitTicket() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_titleController.text.trim().length < 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul minimal 5 karakter'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_descriptionController.text.trim().length < 20) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Deskripsi minimal 20 karakter'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isCreating = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    widget.onCreateTicket(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _selectedCategory,
      subCategory: _selectedSubCategory,
      severity: _selectedSeverity,
      attachments: _attachments,
    );

    setState(() {
      _isCreating = false;
    });

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 10,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.92,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header dengan gradient
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color(0xFF3B82F6), const Color(0xFF2563EB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.support_agent,
                        color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Buat Ticket Baru',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Laporkan masalah Anda dengan detail',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.close,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),

            // Form dengan validasi
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title field dengan validasi real-time
                      _buildFormSection(
                        icon: Icons.title,
                        title: 'Judul Masalah',
                        subtitle:
                            'Judul yang jelas untuk mempercepat penanganan',
                        child: TextFormField(
                          controller: _titleController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Judul tidak boleh kosong';
                            }
                            if (value.trim().length < 5) {
                              return 'Judul minimal 5 karakter';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'Contoh: Internet mati total',
                            prefixIcon: Icon(
                              Icons.title,
                              color: _isTitleValid ? Colors.green : Colors.grey,
                            ),
                            suffixIcon: _titleController.text.isNotEmpty
                                ? Icon(
                                    _isTitleValid
                                        ? Icons.check_circle
                                        : Icons.error,
                                    color: _isTitleValid
                                        ? Colors.green
                                        : Colors.red,
                                    size: 20,
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color:
                                    _isTitleValid ? Colors.green : Colors.grey,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color:
                                    _isTitleValid ? Colors.green : Colors.grey,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                  color: Color(0xFF3B82F6), width: 2),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                  color: Colors.red, width: 1.5),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Category dengan design yang lebih baik
                      _buildFormSection(
                        icon: Icons.category,
                        title: 'Kategori Masalah',
                        subtitle:
                            'Pilih kategori yang sesuai dengan masalah Anda',
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: const Color(0xFFE5E7EB), width: 1.5),
                          ),
                          child: DropdownButtonFormField<String>(
                            value: _selectedCategory,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.category,
                                  color: Color(0xFF3B82F6)),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                            ),
                            borderRadius: BorderRadius.circular(12),
                            items: widget.categorySubCategories.keys
                                .map((category) {
                              return DropdownMenuItem(
                                value: category,
                                child: Text(
                                  category,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedCategory = value!;
                                _selectedSubCategory = widget
                                    .categorySubCategories[_selectedCategory]!
                                    .first;
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Sub Category
                      _buildFormSection(
                        icon: Icons.subdirectory_arrow_right,
                        title: 'Sub Kategori',
                        subtitle: 'Spesifikasikan jenis masalah Anda',
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: const Color(0xFFE5E7EB), width: 1.5),
                          ),
                          child: DropdownButtonFormField<String>(
                            value: _selectedSubCategory,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(
                                  Icons.subdirectory_arrow_right,
                                  color: Color(0xFF3B82F6)),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                            ),
                            borderRadius: BorderRadius.circular(12),
                            items: widget
                                .categorySubCategories[_selectedCategory]!
                                .map((subCategory) {
                              return DropdownMenuItem(
                                value: subCategory,
                                child: Text(
                                  subCategory,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedSubCategory = value!;
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Severity dengan visual yang lebih baik
                      _buildFormSection(
                        icon: Icons.priority_high,
                        title: 'Tingkat Urgensi',
                        subtitle: 'Berapa tingkat keparahan masalah ini?',
                        child: Column(
                          children: ['Low', 'Medium', 'High', 'Critical']
                              .map((severity) {
                            final isSelected = _selectedSeverity == severity;
                            final color = _getSeverityColor(severity);
                            final icon = _getSeverityIcon(severity);

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedSeverity = severity;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? color.withOpacity(0.1)
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected
                                        ? color
                                        : const Color(0xFFE5E7EB),
                                    width: isSelected ? 2 : 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Icon(icon, color: color, size: 20),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        '$severity - ${_getSeverityLabel(severity)}',
                                        style: TextStyle(
                                          fontWeight: isSelected
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: isSelected
                                              ? color
                                              : const Color(0xFF1F2937),
                                        ),
                                      ),
                                    ),
                                    if (isSelected)
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          color: color,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 14,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Description dengan character counter
                      _buildFormSection(
                        icon: Icons.description,
                        title: 'Deskripsi Detail',
                        subtitle:
                            'Jelaskan masalah Anda secara detail (${_descriptionController.text.length}/500 karakter)',
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _descriptionController,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Deskripsi tidak boleh kosong';
                                }
                                if (value.trim().length < 20) {
                                  return 'Deskripsi minimal 20 karakter';
                                }
                                if (value.length > 500) {
                                  return 'Deskripsi maksimal 500 karakter';
                                }
                                return null;
                              },
                              maxLines: 5,
                              maxLength: 500,
                              decoration: InputDecoration(
                                hintText:
                                    'Jelaskan masalah Anda secara detail...\n\nTips:\n• Sejak kapan masalah terjadi?\n• Apa yang sudah Anda coba?\n• Apakah ada pesan error?',
                                prefixIcon: Icon(
                                  Icons.description,
                                  color: _isDescriptionValid
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                                suffixIcon:
                                    _descriptionController.text.isNotEmpty
                                        ? Icon(
                                            _isDescriptionValid
                                                ? Icons.check_circle
                                                : Icons.error,
                                            color: _isDescriptionValid
                                                ? Colors.green
                                                : Colors.red,
                                            size: 20,
                                          )
                                        : null,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _isDescriptionValid
                                        ? Colors.green
                                        : Colors.grey,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _isDescriptionValid
                                        ? Colors.green
                                        : Colors.grey,
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Color(0xFF3B82F6), width: 2),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Colors.red, width: 1.5),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 14),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: Colors.blue[600],
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Semakin detail deskripsi Anda, semakin cepat kami membantu menyelesaikan masalah.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.blue[600],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Attachments
                      _buildFormSection(
                        icon: Icons.attach_file,
                        title: 'Lampiran (Opsional)',
                        subtitle: 'Tambahkan gambar atau dokumen terkait',
                        child: Column(
                          children: [
                            if (_attachments.isEmpty)
                              GestureDetector(
                                onTap: _pickAttachment,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF9FAFB),
                                    border: Border.all(
                                      color: const Color(0xFFE5E7EB),
                                      width: 1.5,
                                      style: BorderStyle.solid,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.cloud_upload,
                                        size: 40,
                                        color: Colors.grey[400],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Klik untuk upload lampiran',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Maksimal 5 file, ukuran maks 10MB per file',
                                        style: TextStyle(
                                          color: Colors.grey[500],
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            else
                              Column(
                                children: [
                                  ..._attachments.asMap().entries.map((entry) {
                                    final index = entry.key;
                                    final attachment = entry.value;
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 8),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF3F4F6),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: const Color(0xFFE5E7EB)),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            _getFileIcon(attachment),
                                            color:
                                                _getFileIconColor(attachment),
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                              child: Text(attachment,
                                                  style: const TextStyle(
                                                      fontSize: 12))),
                                          IconButton(
                                            onPressed: () =>
                                                _removeAttachment(index),
                                            icon: Icon(Icons.close,
                                                color: Colors.red[400],
                                                size: 18),
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(
                                                minWidth: 32, minHeight: 32),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                  if (_attachments.length < 5)
                                    GestureDetector(
                                      onTap: _pickAttachment,
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.blue[50],
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color: Colors.blue[200]!),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.add,
                                                color: Colors.blue[600],
                                                size: 20),
                                            const SizedBox(width: 8),
                                            Text(
                                              'Tambah Lampiran',
                                              style: TextStyle(
                                                color: Colors.blue[600],
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Actions dengan design yang lebih baik
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isCreating
                          ? null
                          : () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Color(0xFF9CA3AF)),
                      ),
                      child: const Text(
                        'Batal',
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _isCreating ? null : _submitTicket,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: _isCreating
                          ? const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text('Mengirim...'),
                              ],
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.send),
                                SizedBox(width: 8),
                                Text(
                                  'Kirim Ticket',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods
  Widget _buildFormSection({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Column(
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
              child: Icon(icon, color: const Color(0xFF3B82F6), size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'Low':
        return Colors.green;
      case 'Medium':
        return Colors.orange;
      case 'High':
        return Colors.red;
      case 'Critical':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getSeverityIcon(String severity) {
    switch (severity) {
      case 'Low':
        return Icons.check_circle;
      case 'Medium':
        return Icons.warning;
      case 'High':
        return Icons.error;
      case 'Critical':
        return Icons.dangerous;
      default:
        return Icons.help;
    }
  }

  String _getSeverityLabel(String severity) {
    switch (severity) {
      case 'Low':
        return 'Rendah';
      case 'Medium':
        return 'Sedang';
      case 'High':
        return 'Tinggi';
      case 'Critical':
        return 'Kritis';
      default:
        return severity;
    }
  }

  IconData _getFileIcon(String fileName) {
    final extension = fileName.toLowerCase().split('.').last;
    switch (extension) {
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
      case 'bmp':
        return Icons.image;
      case 'mp4':
      case 'mov':
      case 'avi':
      case 'mkv':
      case 'wmv':
        return Icons.videocam;
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
      case 'docx':
        return Icons.description;
      case 'txt':
        return Icons.text_snippet;
      case 'xls':
      case 'xlsx':
        return Icons.table_chart;
      case 'ppt':
      case 'pptx':
        return Icons.slideshow;
      default:
        return Icons.insert_drive_file;
    }
  }

  Color _getFileIconColor(String fileName) {
    final extension = fileName.toLowerCase().split('.').last;
    switch (extension) {
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
      case 'bmp':
        return Colors.green;
      case 'mp4':
      case 'mov':
      case 'avi':
      case 'mkv':
      case 'wmv':
        return Colors.red;
      case 'pdf':
        return Colors.red[600]!;
      case 'doc':
      case 'docx':
        return Colors.blue[600]!;
      case 'txt':
        return Colors.grey[600]!;
      case 'xls':
      case 'xlsx':
        return Colors.green[600]!;
      case 'ppt':
      case 'pptx':
        return Colors.orange[600]!;
      default:
        return Colors.grey;
    }
  }
}

// Dialog untuk detail ticket
class _TicketDetailDialog extends StatelessWidget {
  const _TicketDetailDialog({required this.ticket});

  final SupportTicket ticket;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxHeight: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.confirmation_number,
                      color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ticket.id,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Dibuat: ${_formatDateTime(ticket.createdAt)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status and Severity
                    Row(
                      children: [
                        _StatusBadge(status: ticket.status),
                        const SizedBox(width: 8),
                        _SeverityBadge(severity: ticket.severity),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Title
                    const Text(
                      'Judul Masalah',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ticket.title,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Description
                    const Text(
                      'Deskripsi',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ticket.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Category
                    _buildDetailRow('Kategori', ticket.category),
                    _buildDetailRow('Sub Kategori', ticket.subCategory),

                    if (ticket.assignedTechnician != null) ...[
                      _buildDetailRow('Teknisi', ticket.assignedTechnician!),
                    ],

                    if (ticket.estimatedResolution != null) ...[
                      _buildDetailRow(
                          'Estimasi Selesai', ticket.estimatedResolution!),
                    ],

                    if (ticket.resolutionNotes != null) ...[
                      const SizedBox(height: 8),
                      const Text(
                        'Catatan Penyelesaian',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        ticket.resolutionNotes!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],

                    // Timeline
                    const SizedBox(height: 16),
                    const Text(
                      'Timeline',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildTimeline(),
                  ],
                ),
              ),
            ),

            // Actions
            Container(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82F6),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Tutup'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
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
              value,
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

  Widget _buildTimeline() {
    final items = [
      {
        'title': 'Ticket Dibuat',
        'time': _formatDateTime(ticket.createdAt),
        'completed': true
      },
      if (ticket.status != 'Open')
        {
          'title': 'Diproses',
          'time': _formatDateTime(ticket.updatedAt ?? ticket.createdAt),
          'completed': true
        },
      if (ticket.status == 'In Progress')
        {
          'title': 'Teknisi Ditugaskan',
          'time': 'Estimasi 1-2 jam lagi',
          'completed': false
        },
      if (ticket.status == 'Resolved' || ticket.status == 'Closed')
        {
          'title': 'Selesai',
          'time': _formatDateTime(ticket.updatedAt ?? ticket.createdAt),
          'completed': true
        },
    ];

    return Column(
      children: items.map((item) {
        final isLast = item == items.last;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color:
                        item['completed'] == true ? Colors.green : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                  child: item['completed'] == true
                      ? const Icon(Icons.check, color: Colors.white, size: 10)
                      : null,
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 30,
                    color:
                        item['completed'] == true ? Colors.green : Colors.grey,
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: item['completed'] == true
                            ? const Color(0xFF1F2937)
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item['time'] as String,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}

// WiFi icon
class WiFiSettings {
  static const IconData wifi = Icons.wifi;
}
