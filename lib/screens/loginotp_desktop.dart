import 'package:flutter/material.dart';

class LoginOtpDesktop extends StatefulWidget {
  const LoginOtpDesktop({super.key});

  @override
  State<LoginOtpDesktop> createState() => _LoginOtpDesktopState();
}

class _LoginOtpDesktopState extends State<LoginOtpDesktop> {
  static const Color _beigeBg       = Color(0xFFF5EDE0);
  static const Color _white          = Color(0xFFFFFFFF);
  static const Color _textPrimary    = Color(0xFF111111);
  static const Color _textSecondary  = Color(0xFF6B7280);
  static const Color _whatsAppGreen  = Color(0xFF25D366);

  // Kode yang ditampilkan di kotak-kotak (8 karakter)
  static const List<String> _codeChars = [
    '8',
    '3',
    '3',
    'N',
    '-',
    'R',
    'Q',
    'F',
    'S',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _beigeBg,
      body: Column(
        children: [
          // ── WhatsApp Logo kiri atas ─────────────────────────────
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 20),
            child: Align(
              alignment: Alignment.topLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'lib/assets/image/logowa.png',
                    width: 28,
                    height: 28,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'WhatsApp',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ── Body tengah ────────────────────────────────────────
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildBanner(),
                      const SizedBox(height: 16),
                      _buildMainCard(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      width: 700,
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
      child: Row(
        children: [
          // ── Ikon unduh ──
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.laptop_mac_outlined,
              size: 28,
              color: _textSecondary,
            ),
          ),
          const SizedBox(width: 20),
          // ── Text ──
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Unduh WhatsApp untuk Windows',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Dapatkan fitur ekstra seperti menelepon suara dan video, berbagi layar, dan masih banyak lagi.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: _textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // ── Unduh Button ──
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _whatsAppGreen,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              elevation: 0,
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Unduh', style: TextStyle(color: Colors.black)),
                SizedBox(width: 8),
                Icon(Icons.download_outlined, size: 16, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainCard() {
    return Container(
      width: 700,
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Judul ──
          const Text(
            'Masukkan kode di telepon',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          // ── Subtitle dengan nomor & edit ──
          Row(
            children: [
              const Text(
                'Menautkan akun WhatsApp ',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: _textSecondary,
                ),
              ),
              const Text(
                '+62 815-2611-67882',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _textPrimary,
                ),
              ),
              const Text(
                ' (',
                style: TextStyle(
                  fontSize: 13,
                  color: _textSecondary,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'edit',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _whatsAppGreen,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const Text(
                ')',
                style: TextStyle(
                  fontSize: 13,
                  color: _textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // ── Kotak-kotak kode ──
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: _codeChars.map((char) {
              if (char == '-') {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    '-',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: _textSecondary,
                    ),
                  ),
                );
              }
              return Container(
                margin: const EdgeInsets.only(right: 8),
                width: 48,
                height: 52,
                decoration: BoxDecoration(
                  color: _white,
                  border: Border.all(color: const Color(0xFFD1D5DB), width: 1.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  char,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),

          // ── Langkah-langkah ──
          _buildStep(
            number: '1',
            child: Row(
              children: [
                const Text(
                  'Buka ',
                  style: TextStyle(fontSize: 13, color: _textPrimary),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _whatsAppGreen,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'WhatsApp',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _white,
                    ),
                  ),
                ),
                const Text(
                  ' di telepon',
                  style: TextStyle(fontSize: 13, color: _textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildStep(
            number: '2',
            child: Row(
              children: [
                const Text(
                  'Di Android ketuk ',
                  style: TextStyle(fontSize: 13, color: _textPrimary),
                ),
                _buildCircleIcon('Menu', Icons.more_vert, const Color(0xFF4B5563)),
                const Text(
                  ' · ',
                  style: TextStyle(color: _textSecondary),
                ),
                const Text(
                  'Di iPhone ketuk ',
                  style: TextStyle(fontSize: 13, color: _textPrimary),
                ),
                _buildCircleIcon('Pengaturan', Icons.settings_outlined, const Color(0xFF4B5563)),
                const SizedBox(width: 4),
                const Text(
                  'Pengaturan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _textPrimary,
                  ),
                ),
                _buildInfoIcon(),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildStep(
            number: '3',
            child: RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 13, color: _textPrimary),
                children: [
                  TextSpan(text: 'Ketuk '),
                  TextSpan(
                    text: 'Perangkat tertaut',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(text: ', lalu '),
                  TextSpan(
                    text: 'Tautkan perangkat',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildStep(
            number: '4',
            child: const Text(
              'Ketuk Tautkan dengan nomor telepon saja, lalu masukkan kode ini di telepon Anda',
              style: TextStyle(fontSize: 13, color: _textPrimary),
            ),
          ),
          const SizedBox(height: 24),

          // ── Login dengan kode QR ──
          InkWell(
            onTap: () {},
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Login dengan kode QR',
                  style: TextStyle(
                    color: _textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: _textPrimary,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(
                  Icons.chevron_right,
                  color: _textPrimary,
                  size: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep({required String number, required Widget child}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Nomor lingkaran
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD1D5DB), width: 1.2),
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(child: child),
      ],
    );
  }

  Widget _buildCircleIcon(String tooltip, IconData icon, Color color) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 24,
        height: 24,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFD1D5DB), width: 1),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  Widget _buildInfoIcon() {
    return Container(
      width: 16,
      height: 16,
      margin: const EdgeInsets.only(left: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFD1D5DB), width: 1),
      ),
      alignment: Alignment.center,
      child: const Text(
        'i',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: _textSecondary,
        ),
      ),
    );
  }
}
