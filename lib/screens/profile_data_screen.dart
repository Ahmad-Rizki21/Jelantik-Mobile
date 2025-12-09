import 'package:flutter/material.dart';
// 1. Mengganti import ke package yang benar
import 'package:image_picker/image_picker.dart'; 
import 'dart:io';

// 2. Mengubah menjadi StatefulWidget untuk menyimpan gambar yang dipilih
class ProfileDataScreen extends StatefulWidget {
  const ProfileDataScreen({super.key});

  @override
  State<ProfileDataScreen> createState() => _ProfileDataScreenState();
}

class _ProfileDataScreenState extends State<ProfileDataScreen> {
  // 3. Variabel untuk menyimpan file gambar
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F3FF),
      appBar: AppBar(
        title: const Text(
          'Data Profil',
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
          // Bagian Foto Profil
          _buildSection(
            context,
            'Foto Profil',
            [
              _buildProfilePictureItem(),
            ],
          ),
          const SizedBox(height: 24),
          
          // Bagian Informasi Pribadi
          _buildSection(
            context,
            'Informasi Pribadi',
            [
              _buildProfileTile('Nama Lengkap', 'Ahmad Rizki', () {
                // TODO: Arahkan ke layar edit nama
              }),
              _buildProfileTile('Email', 'ahmad.rizki21@gmail.com', () {
                // TODO: Arahkan ke layar edit email
              }),
              _buildProfileTile('Nomor Telepon', '1222502221027', () {
                // TODO: Arahkan ke layar edit telepon
              }),
              _buildProfileTile('Alamat', 'Bekasi, Jawa Barat, Indonesia', () {
                // TODO: Arahkan ke layar edit alamat
              }),
            ],
          ),
          const SizedBox(height: 24),
          
          // Bagian Informasi Akun
          _buildSection(
            context,
            'Informasi Akun',
            [
              _buildProfileTile('ID Pelanggan', '1222502221027', null, isReadOnly: true),
              _buildProfileTile('Paket', 'Spark - 50 Mbps', () {
                // TODO: Arahkan ke detail paket
              }),
              _buildProfileTile('Status', 'Aktif hingga 28 Des 2025', null, isReadOnly: true),
            ],
          ),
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

  Widget _buildProfilePictureItem() {
    return InkWell(
      // 5. Panggil method untuk menampilkan pilihan kamera/galeri
      onTap: _showImageSourceDialog,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              // 4. Tampilkan gambar yang dipilih jika ada, jika tidak, tampilkan gambar default
              backgroundImage: _imageFile != null
                  ? FileImage(_imageFile!) as ImageProvider
                  : const AssetImage('assets/images/Ellipse 245.png'),
              backgroundColor: Colors.grey.shade200,
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ubah Foto Profil',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Ketuk untuk mengubah foto profil',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.camera_alt_outlined,
              color: Color(0xFF3B82F6),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  // 6. Method untuk menampilkan dialog pilihan sumber gambar
  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Pilih dari Galeri'),
                onTap: () {
                  _pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Ambil Foto dari Kamera'),
                onTap: () {
                  _pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // 7. Method untuk mengambil gambar
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 800,
      );

      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengambil gambar: $e'),
        ),
      );
    }
  }

  Widget _buildProfileTile(String title, String value, VoidCallback? onTap, {bool isReadOnly = false}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                ],
              ),
            ),
            if (!isReadOnly)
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
}

