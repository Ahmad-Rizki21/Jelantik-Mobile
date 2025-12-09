class Pelanggan {
  final String idPelanggan;
  final String nama;
  final String nomorTelepon;
  final String email;
  final DateTime aktifHingga;
  final String tagihanSelanjutnya;
  final String statusTagihan;

  Pelanggan({
    required this.idPelanggan,
    required this.nama,
    required this.nomorTelepon,
    required this.email,
    required this.aktifHingga,
    required this.tagihanSelanjutnya,
    this.statusTagihan = 'Lunas',
  });

  // Dummy data untuk development
  static Pelanggan dummy() {
    return Pelanggan(
      idPelanggan: 'FTTH-1222502221027',
      nama: 'Ahmad-Rizki21',
      nomorTelepon: '0822-2361-6884',
      email: 'ahmad.rizki21@gmail.com',
      aktifHingga: DateTime(2025, 12, 28),
      tagihanSelanjutnya: '01-01-2025',
      statusTagihan: 'Lunas',
    );
  }

  // Format tanggal untuk tampilan
  String get formattedAktifHingga {
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${aktifHingga.day} ${months[aktifHingga.month - 1]} ${aktifHingga.year}';
  }

  // Format tanggal singkat untuk tampilan
  String get formattedAktifHinggaShort {
    final day = aktifHingga.day.toString().padLeft(2, '0');
    final month = months[aktifHingga.month - 1];
    return '$day $month ${aktifHingga.year}';
  }

  // List nama bulan dalam bahasa Indonesia
  static const List<String> months = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ];
}