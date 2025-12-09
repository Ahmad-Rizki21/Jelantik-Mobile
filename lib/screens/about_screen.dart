import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Temporarily disabled

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        title: const Text(
          'Tentang',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 24,
            color: Color(0xFF1E1E1E),
          ),
        ),
        backgroundColor: const Color(0xFFF0F3FF),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1F2937)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // App Information Section
          _buildSection(
            context,
            'Informasi Aplikasi',
            [
              _buildInfoTile('Nama Aplikasi', 'Jelantik App'),
              _buildInfoTile('Versi', '1.0.0'),
              _buildInfoTile('Build Number', '1'),
              _buildInfoTile('Terakhir Diperbarui', 'September 2025'),
            ],
          ),
          const SizedBox(height: 24),
          
          // Company Information Section
          _buildSection(
            context,
            'Informasi Perusahaan',
            [
              _buildInfoTile('Perusahaan', 'PT. Artacom Indo Jejaring'),
              _buildInfoTile('Alamat', 'Bekasi, Jawa Barat, Indonesia'),
              _buildInfoTile('Telepon', '(021) 123-4567'),
              _buildInfoTile('Email', 'info@jelantik.com'),
              _buildInfoTile('Website', 'www.jelantik.com'),
            ],
          ),
          const SizedBox(height: 24),
          
          // Social Media Section
          _buildSection(
            context,
            'Ikuti Kami',
            [
              _buildSocialTile(
                'Instagram',
                '@artacomindojejaring',
                Icons.photo_camera, // Temporary replacement for FontAwesomeIcons.instagram
                () {
                  // TODO: Open Instagram
                },
              ),
              _buildSocialTile(
                'Twitter / X',
                '@artacomindo',
                Icons.message, // Temporary replacement for FontAwesomeIcons.twitter
                () {
                  // TODO: Open Twitter
                },
              ),
              _buildSocialTile(
                'Website',
                'www.jelantik.com',
                Icons.language,
                () {
                  // TODO: Open website
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Legal Section
          _buildSection(
            context,
            'Legal',
            [
              _buildActionTile(
                'Syarat dan Ketentuan',
                'Baca syarat dan ketentuan kami',
                Icons.description_outlined,
                () {
                  // TODO: Open terms of service
                },
              ),
              _buildActionTile(
                'Kebijakan Privasi',
                'Pelajari cara kami melindungi data Anda',
                Icons.privacy_tip_outlined,
                () {
                  // TODO: Open privacy policy
                },
              ),
              _buildActionTile(
                'Lisensi Open Source',
                'Lihat lisensi pihak ketiga',
                Icons.code_outlined,
                () {
                  // TODO: Show licenses
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // App Logo and Copyright
          _buildAppLogoSection(),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> tiles) {
    return Container(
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
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ),
          ListView.separated(
            itemCount: tiles.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => tiles[index],
            separatorBuilder: (context, index) => const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFF0F3FF),
              indent: 16,
              endIndent: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon( // Replaced FaIcon with Icon
                icon,
                color: const Color(0xFF3B82F6),
                size: 20,
              ),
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
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.open_in_new,
              color: Color(0xFF6B7280),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF6B7280).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF6B7280),
                size: 20,
              ),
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
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF6B7280),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppLogoSection() {
    return Container(
      padding: const EdgeInsets.all(24.0),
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
        children: [
          // App Logo (you can replace with your actual logo)
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.wifi,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Jelantik App',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Pendamping layanan internet terpercaya Anda',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Â© 2025 PT. Artacom Indo Jejaring\nSemua hak dilindungi undang-undang',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF9CA3AF),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}