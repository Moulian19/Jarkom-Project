class Kue {
  final String id;
  final String nama;
  final String kategori; // Birthday Cake, Bolu, Brownies, Cookies
  final String harga;
  final String satuan;
  final String deskripsiSingkat;
  final String deskripsiLengkap;
  final String gambarUrl;

  const Kue({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.satuan,
    required this.deskripsiSingkat,
    required this.deskripsiLengkap,
    required this.gambarUrl,
  });
}