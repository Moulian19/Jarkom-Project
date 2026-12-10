import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/kue_model.dart';

class DetailKuePage extends StatelessWidget {
  final Kue kue;

  const DetailKuePage({super.key, required this.kue});

  Future<void> _pesanWhatsApp() async {
    final pesan = Uri.encodeComponent(
      'Halo Rona Kue, saya ingin memesan ${kue.nama} (${kue.harga} ${kue.satuan}).',
    );
    final url = Uri.parse('https://wa.me/628997497787?text=$pesan');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 800;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF7F0),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF3B2B23)),
        title: Text(
          'Detail Kue',
          style: GoogleFonts.playfairDisplay(
            color: const Color(0xFF3B2B23),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE8E0D5)),
              ),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildImage()),
                        const SizedBox(width: 36),
                        Expanded(child: _buildInfo(context)),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildImage(),
                        const SizedBox(height: 24),
                        _buildInfo(context),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Image.network(
          kue.gambarUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: const Color(0xFFF0EAE1),
            child: const Icon(Icons.cake, size: 64, color: Color(0xFF3B2B23)),
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF5EFE6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            kue.kategori,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF8C6D46),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          kue.nama,
          style: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF3B2B23),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              kue.harga,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF3B2B23),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              kue.satuan,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: const Color(0xFF7A6A5E),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Deskripsi Produk',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF3B2B23),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          kue.deskripsiLengkap,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            height: 1.6,
            color: const Color(0xFF5C4D44),
          ),
        ),
        const SizedBox(height: 28),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: _pesanWhatsApp,
              icon: const Icon(Icons.chat_bubble_outline, size: 18),
              label: const Text('Pesan via WhatsApp'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE5C158),
                foregroundColor: const Color(0xFF3B2B23),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                textStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF3B2B23),
                side: const BorderSide(color: Color(0xFFD5CBBF)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Kembali'),
            ),
          ],
        ),
      ],
    );
  }
}