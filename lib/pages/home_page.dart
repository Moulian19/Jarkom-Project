import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/kue_data.dart';
import '../models/kue_model.dart';
import 'detail_kue_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _katalogKey = GlobalKey();
  String _selectedKategori = 'Semua jenis kue';

  List<Kue> get _kueTersaring {
    if (_selectedKategori == 'Semua jenis kue') {
      return daftarKue;
    }
    return daftarKue.where((k) => k.kategori == _selectedKategori).toList();
  }

  void _scrollKeKatalog() {
    final context = _katalogKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _bukaWhatsApp() async {
    final url = Uri.parse('https://wa.me/6281234567890');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F0),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildNavbar(),
            _buildHeroSection(),
            _buildKatalogSection(),
            _buildAlamatTokoSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFEAE3D5))),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE5C158),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.bakery_dining,
                        size: 18, color: Color(0xFF3B2B23)),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Rona Kue',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF3B2B23),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: () => _scrollController.animateTo(0,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOut),
                    child: const Text('Beranda',
                        style: TextStyle(color: Color(0xFF3B2B23))),
                  ),
                  TextButton(
                    onPressed: _scrollKeKatalog,
                    child: const Text('Katalog',
                        style: TextStyle(color: Color(0xFF5C4D44))),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _bukaWhatsApp,
                    icon: const Icon(Icons.chat_bubble_outline, size: 16),
                    label: const Text('Pesan via WhatsApp'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE5C158),
                      foregroundColor: const Color(0xFF3B2B23),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 820;
              final teksHero = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '— TOKO KUE RUMAHAN',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF8C6D46),
                    ),
                  ),
                  const SizedBox(height: 16),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.playfairDisplay(
                        fontSize: isWide ? 52 : 38,
                        height: 1.15,
                        color: const Color(0xFF3B2B23),
                      ),
                      children: const [
                        TextSpan(text: 'Kue rumahan,\n'),
                        TextSpan(
                          text: 'rasa istimewa.',
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Color(0xFF9C7238),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Dari bolu lembut hingga kukis renyah, temukan kue untuk teman ngopi, hantaran, dan perayaan kecil.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      height: 1.6,
                      color: const Color(0xFF5C4D44),
                    ),
                  ),
                  const SizedBox(height: 28),
                  ElevatedButton(
                    onPressed: _scrollKeKatalog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B2B23),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Lihat katalog  ↓'),
                  ),
                ],
              );

              final gambarHero = ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Image.network(
                    daftarKue.first.gambarUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              );

              if (isWide) {
                return Row(
                  children: [
                    Expanded(flex: 5, child: teksHero),
                    const SizedBox(width: 48),
                    Expanded(flex: 6, child: gambarHero),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  teksHero,
                  const SizedBox(height: 32),
                  gambarHero,
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildKatalogSection() {
    return Container(
      key: _katalogKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Katalog + Dropdown 4 Jenis Kue
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.end,
                runSpacing: 16,
                spacing: 24,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MENU TOKO',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF8C6D46),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Katalog Kue',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 34,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF3B2B23),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Pilih kue untuk melihat detail produk atau dibagikan.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          color: const Color(0xFF7A6A5E),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 240,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jenis kue',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            color: const Color(0xFF7A6A5E),
                          ),
                        ),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedKategori,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide:
                                  const BorderSide(color: Color(0xFFE0D7C8)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide:
                                  const BorderSide(color: Color(0xFFE0D7C8)),
                            ),
                          ),
                          items: daftarKategoriKue.map((kategori) {
                            return DropdownMenuItem(
                              value: kategori,
                              child: Text(kategori,
                                  style: const TextStyle(fontSize: 14)),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedKategori = value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              // Grid Kartu Kue
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 1;
                  if (constraints.maxWidth >= 900) {
                    crossAxisCount = 3;
                  } else if (constraints.maxWidth >= 580) {
                    crossAxisCount = 2;
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _kueTersaring.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.88,
                    ),
                    itemBuilder: (context, index) {
                      final kue = _kueTersaring[index];
                      return _buildKueCard(kue);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKueCard(Kue kue) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailKuePage(kue: kue)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEAE3D5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.network(kue.gambarUrl, fit: BoxFit.cover),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5EFE6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      kue.kategori,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8C6D46),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    kue.nama,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF3B2B23),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    kue.deskripsiSingkat,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: const Color(0xFF7A6A5E),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        kue.harga,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF3B2B23),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        kue.satuan,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: const Color(0xFF7A6A5E),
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
    );
  }

  Widget _buildAlamatTokoSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEAE3D5)),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 16,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5EFE6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.location_on_outlined,
                          color: Color(0xFF3B2B23), size: 26),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alamat Toko Kue',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF3B2B23),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Jl. Melati Indah No. 24, Kebayoran Baru, Jakarta Selatan 12130',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            color: const Color(0xFF5C4D44),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Buka setiap hari • 08.00 – 20.00 WIB',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            color: const Color(0xFF8C6D46),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: const Color(0xFF33241D),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pesan lewat WhatsApp',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Kirim nama kue, jumlah, dan tanggal yang diinginkan lewat WhatsApp.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          color: const Color(0xFFCBBFB6),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Rona Kue',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18,
                      color: const Color(0xFFE5C158),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                '© Rona Kue',
                style: TextStyle(fontSize: 12, color: Color(0xFF9E8F85)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}