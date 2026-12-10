import '../models/kue_model.dart';

const List<String> daftarKategoriKue = [
  'Semua jenis kue',
  'Birthday Cake',
  'Bolu',
  'Brownies',
  'Cookies',
];

const List<Kue> daftarKue = [
  Kue(
    id: '1',
    nama: 'Bolu Cokelat Ganache',
    kategori: 'Bolu',
    harga: 'Rp125.000',
    satuan: '/ loyang',
    deskripsiSingkat: 'Bolu cokelat lembut berlapis ganache pekat.',
    deskripsiLengkap:
        'Bolu cokelat panggang dengan tekstur lembap dan ringan, dilapisi cokelat ganache dark chocolate premium yang lumer di mulut. Cocok untuk teman ngopi sore maupun hantaran keluarga. Dibuat fresh setiap hari tanpa bahan pengawet.',
    gambarUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800',
  ),
  Kue(
    id: '2',
    nama: 'Classic Birthday Cake',
    kategori: 'Birthday Cake',
    harga: 'Rp250.000',
    satuan: '/ loyang (20 cm)',
    deskripsiSingkat: 'Sponge cake vanila lembut dengan krim mentega dan hiasan elegan.',
    deskripsiLengkap:
        'Kue ulang tahun tiga lapis sponge cake vanila yang lembut, diisi selai stroberi rumahan dan dibalut buttercream yang tidak terlalu manis. Sudah termasuk lilin dan tulisan ucapan sesuai permintaan Anda.',
    gambarUrl: 'https://images.unsplash.com/photo-1558301211-0d8c8ddee6ec?w=800',
  ),
  Kue(
    id: '3',
    nama: 'Bolu Marmer Mentega',
    kategori: 'Bolu',
    harga: 'Rp95.000',
    satuan: '/ loyang',
    deskripsiSingkat: 'Bolu mentega klasik dengan pusaran cokelat.',
    deskripsiLengkap:
        'Bolu marmer jadul menggunakan 100% mentega asli sehingga aromanya harum dan teksturnya padat namun tetap lembut. Perpaduan rasa vanila dan cokelat klasik yang pas untuk suguhan tamu.',
    gambarUrl: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=800',
  ),
  Kue(
    id: '4',
    nama: 'Brownies Fudgy',
    kategori: 'Brownies',
    harga: 'Rp90.000',
    satuan: '/ loyang',
    deskripsiSingkat: 'Brownies cokelat pekat dengan permukaan tipis mengilap.',
    deskripsiLengkap:
        'Fudgy brownies dengan shiny crust renyah di bagian atas dan tekstur chewy serta cokelat pekat di bagian dalam. Menggunakan dark couverture chocolate berkualitas tinggi dengan taburan chocochips.',
    gambarUrl: 'https://images.unsplash.com/photo-1606312619070-d48b4c652a52?w=800',
  ),
  Kue(
    id: '5',
    nama: 'Kukis Cokelat Klasik',
    kategori: 'Cookies',
    harga: 'Rp65.000',
    satuan: '/ 8 pcs',
    deskripsiSingkat: 'Tepi renyah, bagian tengah lembut, cokelat melimpah.',
    deskripsiLengkap:
        'Soft-baked cookies bergaya klasik dengan pinggiran yang garing, bagian tengah yang lembut, dan potongan dark serta milk chocolate di setiap gigitan. Dikemas rapi dalam kotak kedap udara.',
    gambarUrl: 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?w=800',
  ),
  Kue(
    id: '6',
    nama: 'Nastar Nanas',
    kategori: 'Cookies',
    harga: 'Rp85.000',
    satuan: '/ toples',
    deskripsiSingkat: 'Kukis mentega isi selai nanas yang manis dan asam.',
    deskripsiLengkap:
        'Kue kering nastar lumer dengan adonan mentega pilihan dan isian selai nanas madu yang dimasak perlahan hingga karamel. Cocok untuk camilan harian maupun bingkisan hari raya.',
    gambarUrl: 'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?w=800',
  ),
];