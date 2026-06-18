import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_responsive_screen.dart';

class LoginDesktop extends StatefulWidget {
  const LoginDesktop({super.key});

  @override
  State<LoginDesktop> createState() => _LoginDesktopState();
}

class _LoginDesktopState extends State<LoginDesktop> {
  String selectedCountry = 'Indonesia';
  String countryCode = '+62';
  bool _showCodeCard = false;
  final TextEditingController phoneController = TextEditingController();

  static const Color _beigeBg    = Color(0xFFF5EDE0);
  static const Color _white       = Color(0xFFFFFFFF);
  static const Color _strokeBlack = Color(0xFF000000);
  static const Color _textPrimary    = Color(0xFF111111);
  static const Color _textSecondary  = Color(0xFF6B7280);
  static const Color _whatsAppGreen  = Color(0xFF25D366);
  static const List<String> _codeChars = [
    'T',
    'H',
    'W',
    '2',
    '-',
    'N',
    'R',
    'Q',
    'S',
  ];

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _beigeBg,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Banner Container ─────────────────────────────────
                _buildBanner(),
                const SizedBox(height: 16),
                // ── Main Card ────────────────────────────────────────
                _buildMainCard(),
                if (!_showCodeCard) ...[
                  const SizedBox(height: 24),
                  _buildFooterSection(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooterSection() {
    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Don't have a WhatsApp account? ",
              style: TextStyle(
                color: _textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Get started',
                      style: TextStyle(
                        color: _whatsAppGreen,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      color: _whatsAppGreen,
                      size: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Container(
                  width: 80,
                  height: 3,
                  decoration: BoxDecoration(
                    color: _whatsAppGreen,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.lock, size: 14, color: Color(0xFF6B7280)),
            SizedBox(width: 6),
            Text(
              'Your personal messages are end-to-end encrypted',
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBanner() {
    return Container(
      width: 700,
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _strokeBlack, width: 1.5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
      child: Row(
        children: [
          // ── Logo asset dari folder asset image ──
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: _white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(2),
            child: Image.asset(
              'lib/assets/image/logowa.png',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 25),
          // ── Text ──────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Download WhatsApp for Windows',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Get extra features like voice and video calling, screen sharing and more.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: _textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 25),
          // ── Download Button ───────────────────────────────
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _whatsAppGreen,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
                side: const BorderSide(color: Color(0xFF000000), width: 1),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Download',
                  style: TextStyle(color: Colors.black),
                ),
                SizedBox(width: 10),
                Icon(Icons.download_outlined, size: 18, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainCard() {
    if (_showCodeCard) {
      return _buildCodeCard();
    }

    return Container(
      width: 700,           // same width as banner
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _strokeBlack, width: 1.5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 60),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Heading
          const Text(
            'Enter phone number',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          // Subtitle
          const Text(
            'Select a country and enter your phone number.',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: _textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),

          // ── Country Dropdown (pill shape) ─────────────────
          Container(
            width: 360,
            decoration: BoxDecoration(
              color: _white,
              border: Border.all(color: _strokeBlack, width: 1.2),
              borderRadius: BorderRadius.circular(40),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedCountry,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: _textPrimary,
                  size: 22,
                ),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _textPrimary,
                ),
                items: [
                  'Indonesia',
                  'Malaysia',
                  'Philippines',
                  'Singapore',
                  'Thailand',
                  'Vietnam',
                ].map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Row(
                      children: [
                        Text(
                          _getFlag(value),
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(width: 10),
                        Text(value),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedCountry = newValue;
                      countryCode = _getCountryCode(newValue);
                    });
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ── Phone Input (pill shape) ──────────────────────
          Container(
            width: 360,
            decoration: BoxDecoration(
              color: _white,
              border: Border.all(color: _strokeBlack, width: 1.2),
              borderRadius: BorderRadius.circular(40),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  countryCode,
                  style: const TextStyle(
                    color: _textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      hintText: 'Phone number',
                      hintStyle: TextStyle(
                        color: _textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: _textPrimary,
                    ),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),

          // ── Next Button ───────────────────────────────────
          ElevatedButton(
            onPressed: () {
              setState(() => _showCodeCard = true);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1DAA61),
              fixedSize: const Size(128, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              elevation: 0,
            ),
            child: const Text(
              "Next",
              style: TextStyle(
                color: _white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
          const SizedBox(height: 22),

          // ── Log in with QR code (black text, green underline) ──
          InkWell(
            onTap: () {},
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Text with green underline decoration
                Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: _whatsAppGreen,
                        width: 1.5,
                      ),
                    ),
                  ),
                  child: const Text(
                    'Log in with QR code',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right,
                  color: _textPrimary,
                  size: 18,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeCard() {
    return Container(
      width: 700,
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _strokeBlack, width: 1.5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Enter code on phone',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Text(
                'Linking WhatsApp account ',
                style: TextStyle(
                  fontSize: 15,
                  color: _textPrimary,
                ),
              ),
              Flexible(
                child: Text(
                  _formattedPhoneNumber,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
              ),
              const Text(
                ' (',
                style: TextStyle(fontSize: 15, color: _textPrimary),
              ),
              GestureDetector(
                onTap: () => setState(() => _showCodeCard = false),
                child: const Text(
                  'edit',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _whatsAppGreen,
                    decoration: TextDecoration.underline,
                    decorationColor: _whatsAppGreen,
                  ),
                ),
              ),
              const Text(
                ')',
                style: TextStyle(fontSize: 15, color: _textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _codeChars.map(_buildCodeChar).toList(),
            ),
          ),
          const SizedBox(height: 28),
          _buildCodeStep(
            number: '1',
            child: Row(
              children: [
                const Text(
                  'Buka ',
                  style: TextStyle(fontSize: 15, color: _textPrimary),
                ),
                const Text(
                  'WhatsApp',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                const SizedBox(width: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(
                    'lib/assets/image/whatsapp.png',
                    width: 26,
                    height: 26,
                    fit: BoxFit.cover,
                  ),
                ),
                const Text(
                  ' di telepon',
                  style: TextStyle(fontSize: 15, color: _textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildCodeStep(
            number: '2',
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 6,
              children: [
                const Text(
                  'Di Android ketuk ',
                  style: TextStyle(fontSize: 15, color: _textPrimary),
                ),
                const Text(
                  'Menu',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                _buildCircleIcon('Menu', Icons.more_vert),
                const Text(
                  ' - Di iPhone ketuk ',
                  style: TextStyle(fontSize: 15, color: _textPrimary),
                ),
                const Text(
                  'Pengaturan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
                _buildCircleIcon('Pengaturan', Icons.settings_outlined),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildCodeStep(
            number: '3',
            child: RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 15, color: _textPrimary),
                children: [
                  TextSpan(text: 'Ketuk '),
                  TextSpan(
                    text: 'Perangkat tertaut',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: ', lalu '),
                  TextSpan(
                    text: 'Tautkan perangkat',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _buildCodeStep(
            number: '4',
            child: const Text(
              'Ketuk Tautkan dengan nomor telepon saja, lalu masukkan kode ini di telepon Anda',
              style: TextStyle(fontSize: 15, color: _textPrimary),
            ),
          ),
          const SizedBox(height: 22),
          InkWell(
            onTap: () {},
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Login dengan kode QR',
                  style: TextStyle(
                    color: _textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: _whatsAppGreen,
                    decorationThickness: 2,
                  ),
                ),
                SizedBox(width: 6),
                Icon(
                  Icons.chevron_right,
                  color: _textPrimary,
                  size: 18,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeChar(String char) {
    if (char == '-') {
      return GestureDetector(
        onTap: _goToHome,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            '-',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: _textPrimary,
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: _goToHome,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        width: 44,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF9CA3AF), width: 1.2),
        ),
        child: Text(
          char,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: _textPrimary,
          ),
        ),
      ),
    );
  }

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const HomeResponsiveScreen(),
      ),
    );
  }

  Widget _buildCodeStep({required String number, required Widget child}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _strokeBlack, width: 1.2),
          ),
          child: Text(
            number,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _textPrimary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(child: child),
      ],
    );
  }

  Widget _buildCircleIcon(String tooltip, IconData icon) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 22,
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 3),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF9CA3AF), width: 1),
        ),
        child: Icon(icon, size: 14, color: _textSecondary),
      ),
    );
  }

  String get _formattedPhoneNumber {
    final digits = phoneController.text.trim();
    if (digits.isEmpty) {
      return '$countryCode 815-2611-67882';
    }

    return '$countryCode ${_formatPhoneDigits(digits)}';
  }

  String _formatPhoneDigits(String digits) {
    if (digits.length <= 3) {
      return digits;
    }
    if (digits.length <= 7) {
      return '${digits.substring(0, 3)}-${digits.substring(3)}';
    }
    return '${digits.substring(0, 3)}-'
        '${digits.substring(3, 7)}-'
        '${digits.substring(7)}';
  }

  String _getFlag(String country) {
    const Map<String, String> flags = {
      'Indonesia': '🇮🇩',
      'Malaysia': '🇲🇾',
      'Philippines': '🇵🇭',
      'Singapore': '🇸🇬',
      'Thailand': '🇹🇭',
      'Vietnam': '🇻🇳',
    };
    return flags[country] ?? '🌍';
  }

  String _getCountryCode(String country) {
    const Map<String, String> codes = {
      'Indonesia': '+62',
      'Malaysia': '+60',
      'Philippines': '+63',
      'Singapore': '+65',
      'Thailand': '+66',
      'Vietnam': '+84',
    };
    return codes[country] ?? '+1';
  }
}
