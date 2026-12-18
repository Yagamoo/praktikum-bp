class Pelanggan {
  final String id;
  final String nama;
  final String nomorWhatsApp;
  final String? alamat;

  const Pelanggan({
    required this.id,
    required this.nama,
    required this.nomorWhatsApp,
    this.alamat,
  });

  String get kontak {
    return nomorWhatsApp.isEmpty ? 'Tanpa nomor WhatsApp' : nomorWhatsApp;
  }
}
