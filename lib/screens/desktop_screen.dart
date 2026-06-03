import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import 'mobile_screen.dart';

final List<Chat> _desktopChatList = [
  Chat(
    name: 'm',
    message: 'Foto',
    time: '23.52',
    isPinned: true,
    hasStatus: true,
    messageIconAsset: 'lib/assets/image/chatgallery.png',
    avatarUrl: 'lib/assets/image/foto m.png',
  ),
  Chat(
    name: 'TEKNIK INFORMATIKA 2024',
    message: 'Anggota grup mengalami perubahan. Klik u...',
    time: '23.53',
    unreadCount: 74,
    isMuted: true,
    avatarUrl: 'lib/assets/image/teknikinformatika.png',
  ),
  Chat(
    name: 'WhatsApp',
    message: '*Baru: Buat dan bagikan gambar AI ke status ...',
    time: '1/5/2026',
    unreadCount: 25,
    avatarUrl: 'lib/assets/image/whatsapp.png',
  ),
  Chat(
    name: '+62 817-0926-192',
    message: 'Promo Kopi Kenangan Lengkapi profil dan dapatka...',
    time: '1/5/2026',
    avatarUrl: 'lib/assets/image/merugame.png',
  ),
  Chat(
    name: '+62 855-1000-185',
    message: '📣PAY DAY COMINGG!!! Waktunya isi kembali k...',
    time: '28/4/2026',
    unreadCount: 21,
    avatarUrl: 'lib/assets/image/im3.png',
  ),
  Chat(
    name: '+62 851-1726-7701',
    message: 'Assalamualaikum dan selamat pagi kak... Ijin meng...',
    time: '6/4/2026',
    avatarUrl: 'lib/assets/image/komdigi.png',
  ),
  Chat(
    name: '+62 851-1728-7704',
    message: 'Hai Digiers! 👋 Selamat! Kamu diterima sebagai Pe...',
    time: '31/3/2026',
    avatarUrl: 'lib/assets/image/kominfo.png',
  ),
  Chat(
    name: '+62 815-1961-7989',
    message: '🔑 Anda menerima kode sandi satu kali. Untuk kea...',
    time: '9/2/2026',
    avatarUrl: 'lib/assets/image/orangabu_clean.png',
  ),
  Chat(
    name: '+62 815-1931-2947',
    message: '🔑 Anda menerima kode sandi satu kali. Untuk ...',
    time: '6/9/2025',
    unreadCount: 2,
    avatarUrl: 'lib/assets/image/gopay.png',
  ),
  Chat(
    name: '+62 852-1118-1735',
    message: 'Pengingat: Kode Transaksi Anda adalah [Tiger] -...',
    time: '10/8/2025',
    unreadCount: 1,
    avatarUrl: 'lib/assets/image/anson.png',
  ),
  Chat(
    name: '+62 888-0741-9898',
    message: '🔑 Anda menerima kode sandi satu kali. Untuk ...',
    time: '30/7/2025',
    unreadCount: 2,
    avatarUrl: 'lib/assets/image/dana.png',
  ),
  Chat(
    name: '+62 811-4414-030',
    message: 'Mohon maaf dikarenakan kami masih belum mener...',
    time: '20/6/2025',
    avatarUrl: 'lib/assets/image/kalla.png',
  ),
  Chat(
    name: '+62 811-3003-3111',
    message: '🔑 Anda menerima kode sandi satu kali. Untuk ...',
    time: '28/2/2025',
    unreadCount: 2,
    avatarUrl: 'lib/assets/image/merugame.png',
  ),
  Chat(
    name: '+62 815-8228-222',
    message: 'Survey Kepuasan Internet Terima kasih selal...',
    time: '15/2/2025',
    unreadCount: 2,
    messageIconAsset: 'lib/assets/image/chatgallery.png',
    avatarUrl: 'lib/assets/image/im3.png',
  ),
  Chat(
    name: '+62 815-1943-4797',
    message: '🔑 Anda menerima kode sandi satu kali. Untuk kea...',
    time: '19/1/2025',
    avatarUrl: 'lib/assets/image/dana.png',
  ),
  Chat(
    name: '+62 855-7467-0348',
    message: 'Bisnis ini sekarang menggunakan layanan aman da...',
    time: '13/5/2025',
    avatarUrl: 'lib/assets/image/ovo.png',
  ),
  Chat(
    name: '+62 882-0228-13687',
    message: '🌧️NOVEMBER RAIN ALA SOBAT AJITZU 🌧️ Ha...',
    time: '12/11/2024',
    messageIconAsset: 'lib/assets/image/chatgallery.png',
    avatarUrl: 'lib/assets/image/ajici.png',
  ),
  Chat(
    name: '+62 895-0301-0000',
    message: '🔑 Anda menerima kode sandi satu kali. Untuk kea...',
    time: '14/9/2024',
    avatarUrl: 'lib/assets/image/shoope.png',
  ),
];

class DesktopScreen extends StatelessWidget {
  const DesktopScreen({super.key});

  static const _appBg = Color(0xFF111111);
  static const _railBg = Color(0xFF1C1C1C);
  static const _panelBg = Color(0xFF111111);
  static const _searchBg = Color(0xFF2A2A2A);
  static const _surfaceAlt = Color(0xFF1B1C1D);
  static const _textPrimary = Color(0xFFE9EDEF);
  static const _textSecondary = Color(0xFFAEBAC1);
  static const _shortcutIcon = Color(0xFFD1D5DB);
  static const _shortcutText = Color(0xFFE5E7EB);
  static const _green = Color(0xFF25D366);
  static const _darkGreen = Color(0xFF064D3B);
  static const _font = 'Segoe UI';

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width <= 800) {
      return const MobileScreen();
    }

    return Scaffold(
      backgroundColor: _surfaceAlt,
      body: Row(
        children: [
          _buildSidebar(),
          _buildChatPanel(),
          Container(width: 1, color: const Color(0xFF2A2A2A)),
          _buildWelcomePanel(),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 72,
      color: _railBg,
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          _buildSidebarIcon(
                            assetPath: 'lib/assets/sidebar/chatv2_fit.png',
                            isActive: true,
                            notificationCount: '7',
                          ),
                          const SizedBox(height: 14),
                          _buildSidebarIcon(
                            assetPath: 'lib/assets/sidebar/statusv2_fit.png',
                            showOnlineDot: true,
                          ),
                          const SizedBox(height: 15),
                          _buildSidebarIcon(
                            assetPath: 'lib/assets/sidebar/saluranv2_fit.png',
                          ),
                          const SizedBox(height: 15),
                          _buildSidebarIcon(
                            assetPath: 'lib/assets/sidebar/komunitasv2_fit.png',
                            assetSize: 30,
                          ),
                          const SizedBox(height: 22),
                          Container(
                            width: 44,
                            height: 1,
                            color: const Color(0xFF2A2A2A),
                          ),
                          const SizedBox(height: 14),
                          _buildSidebarIcon(
                            assetPath: 'lib/assets/sidebar/metai.png',
                            assetSize: 42,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          _buildSidebarIcon(icon: Icons.photo_library_outlined),
                          const SizedBox(height: 14),
                          _buildSidebarIcon(icon: Icons.settings_outlined),
                          const SizedBox(height: 10),
                          const CircleAvatar(
                            radius: 14,
                            backgroundColor: Color(0xFF303030),
                            child: Icon(
                              Icons.person,
                              size: 16,
                              color: _textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildChatPanel() {
    return Container(
      width: 444,
      color: _panelBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 22, 14),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'WhatsApp',
                    style: TextStyle(
                      color: _textPrimary,
                      fontFamily: _font,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                _buildHeaderIcon(Icons.add_box_outlined),
                _buildHeaderIcon(Icons.more_vert),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: _searchBg,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: _textSecondary, size: 22),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Cari atau mulai obrolan baru',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _textSecondary,
                        fontFamily: _font,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Semua', true),
                  _buildFilterChip('Belum dibaca 8', false),
                  _buildFilterChip('Favorit', false),
                  _buildFilterChip('Grup', false),
                  const SizedBox(width: 10),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF374248)),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: _textPrimary,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Scrollbar(
              thumbVisibility: true,
              thickness: 4,
              radius: const Radius.circular(8),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _desktopChatList.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildArchivedTile();
                  }
                  if (index == _desktopChatList.length + 1) {
                    return _buildEncryptionFooter();
                  }
                  return _buildChatTile(_desktopChatList[index - 1]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomePanel() {
    return Expanded(
      child: Container(
        color: _appBg,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 340,
                  height: 352,
                  decoration: BoxDecoration(
                    color: _surfaceAlt,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'lib/assets/image/logowaweb.png',
                        width: 145,
                        height: 92,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 44),
                      const Text(
                        'Unduh WhatsApp untuk\nWindows',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _textPrimary,
                          fontFamily: _font,
                          fontSize: 22,
                          height: 1.12,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Dapatkan fitur ekstra seperti menelepon suara\ndan video, berbagi layar, dan masih banyak lagi.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _textSecondary,
                          fontFamily: _font,
                          fontSize: 14,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _darkGreen,
                          foregroundColor: _textPrimary,
                          fixedSize: const Size(72, 31),
                          padding: EdgeInsets.zero,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          'Unduh',
                          style: TextStyle(
                            fontFamily: _font,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 31),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 30,
                  runSpacing: 16,
                  children: [
                    _buildShortcutCard(
                      icon: Icons.description_outlined,
                      label: 'Kirim dokumen',
                    ),
                    _buildShortcutCard(
                      icon: Icons.person_add_alt_1_outlined,
                      label: 'Tambah kontak',
                    ),
                    _buildShortcutCard(
                      assetPath: 'lib/assets/sidebar/metai.png',
                      label: 'Tanya Meta AI',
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

  Widget _buildChatTile(Chat chat) {
    final hasKeyIcon = chat.message.contains('Anda menerima kode sandi');
    final rawMessage = chat.messageIconAsset == null
        ? chat.message
        : chat.message.replaceFirst(RegExp(r'^[^A-Za-z0-9+]+\s*'), '');
    final keyTextStart = rawMessage.indexOf('Anda');
    final displayMessage = hasKeyIcon && keyTextStart >= 0
        ? rawMessage.substring(keyTextStart)
        : rawMessage;
    final hasUnread = chat.unreadCount > 0;
    final isPhoneNumber = chat.name.startsWith('+');
    final isRegularName =
        isPhoneNumber || chat.name == 'TEKNIK INFORMATIKA 2024';

    return SizedBox(
      height: 72,
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 24, right: 24),
        leading: chat.hasStatus
            ? Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _green, width: 2),
                ),
                child: _buildAvatar(chat, radius: 20),
              )
            : _buildAvatar(chat),
        title: Row(
          children: [
            Expanded(
              child: Text(
                chat.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _textPrimary,
                  fontFamily: _font,
                  fontSize: 15,
                  fontWeight: isRegularName ? FontWeight.w500 : FontWeight.w700,
                ),
              ),
            ),
            Text(
              chat.time,
              style: TextStyle(
                color: hasUnread ? _green : _textSecondary,
                fontFamily: _font,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        subtitle: Row(
          children: [
            if (hasKeyIcon) ...[
              const Icon(Icons.vpn_key, size: 13, color: _textSecondary),
              const SizedBox(width: 4),
            ] else if (chat.messageIconAsset != null) ...[
              if (chat.name == 'm') ...[
                const Icon(Icons.done_all, size: 16, color: _textSecondary),
                const SizedBox(width: 4),
              ],
              const Icon(
                Icons.image_outlined,
                size: 16,
                color: _textSecondary,
              ),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Text(
                displayMessage,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: chat.messageIconAsset != null
                      ? _textSecondary
                      : hasUnread
                          ? _textPrimary
                          : _textSecondary,
                  fontFamily: _font,
                  fontSize: chat.messageIconAsset != null ? 14 : 13,
                  fontWeight: chat.messageIconAsset != null
                      ? FontWeight.w400
                      : hasUnread
                          ? FontWeight.w700
                          : FontWeight.w400,
                ),
              ),
            ),
            if (chat.isMuted)
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Image.asset(
                  'lib/assets/image/notifoff.png',
                  width: 16,
                  height: 16,
                  fit: BoxFit.contain,
                  opacity: const AlwaysStoppedAnimation(0.85),
                ),
              ),
            if (chat.isPinned)
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Icon(Icons.push_pin, size: 14, color: _textSecondary),
              ),
            if (hasUnread) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: _green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  chat.unreadCount.toString(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: _font,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(Chat chat, {double radius = 24}) {
    final initial = chat.name.startsWith('+')
        ? '#'
        : chat.name[0].toUpperCase();
    return CircleAvatar(
      radius: radius,
      backgroundColor: chat.avatarUrl == null
          ? chat.avatarBgColor
          : Colors.transparent,
      child: chat.avatarUrl == null
          ? Text(
              initial,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            )
          : ClipOval(
              child: Image.asset(
                chat.avatarUrl!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, color: Colors.white),
              ),
            ),
    );
  }

  Widget _buildArchivedTile() {
    return SizedBox(
      height: 58,
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.only(left: 32, right: 28),
        leading: const Icon(
          Icons.archive_outlined,
          color: _textSecondary,
          size: 22,
        ),
        title: const Text(
          'Diarsipkan',
          style: TextStyle(
            color: _textSecondary,
            fontFamily: _font,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        trailing: const Text(
          '@',
          style: TextStyle(
            color: _green,
            fontFamily: _font,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildEncryptionFooter() {
    return Container(
      height: 45,
      margin: const EdgeInsets.symmetric(horizontal: 22),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF2A2A2A), width: 1)),
      ),
      child: const FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_outline, size: 13, color: _textPrimary),
            SizedBox(width: 6),
            Text(
              'Pesan pribadi Anda ',
              style: TextStyle(
                color: _textPrimary,
                fontFamily: _font,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'terenkripsi secara end-to-end',
              style: TextStyle(
                color: _green,
                fontFamily: _font,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0B3D2E) : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF145F48)
                : const Color(0xFF303030),
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isSelected ? _green : _textSecondary,
            fontFamily: _font,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon) {
    return IconButton(
      constraints: const BoxConstraints.tightFor(width: 34, height: 34),
      padding: EdgeInsets.zero,
      icon: Icon(icon, color: _textPrimary, size: 21),
      onPressed: () {},
    );
  }

  Widget _buildSidebarIcon({
    IconData? icon,
    String? assetPath,
    bool isActive = false,
    bool showOnlineDot = false,
    String? notificationCount,
    double assetSize = 25,
  }) {
    return SizedBox(
      width: 48,
      height: 36,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          if (isActive)
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          assetPath != null
              ? Image.asset(
                  assetPath,
                  width: assetSize,
                  height: assetSize,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.circle,
                    color: _textSecondary,
                    size: assetSize,
                  ),
                )
              : Icon(icon, color: _textSecondary, size: 22),
          if (showOnlineDot)
            Positioned(
              top: 3,
              right: 9,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: _green,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          if (notificationCount != null)
            Positioned(
              top: 0,
              right: 7,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: _green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  notificationCount,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildShortcutCard({
    IconData? icon,
    String? assetPath,
    required String label,
  }) {
    return SizedBox(
      width: 90,
      child: Column(
        children: [
          _ShortcutTile(
            icon: icon,
            assetPath: assetPath,
            iconColor: _shortcutIcon,
          ),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _shortcutText,
              fontFamily: _font,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShortcutTile extends StatefulWidget {
  const _ShortcutTile({
    this.icon,
    this.assetPath,
    required this.iconColor,
  });

  final IconData? icon;
  final String? assetPath;
  final Color iconColor;

  @override
  State<_ShortcutTile> createState() => _ShortcutTileState();
}

class _ShortcutTileState extends State<_ShortcutTile> {
  bool _isHovered = false;
  bool _isPressed = false;

  bool get _isActive => _isHovered || _isPressed;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() {
        _isHovered = false;
        _isPressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapCancel: () => setState(() => _isPressed = false),
        onTapUp: (_) => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 82,
          height: 82,
          decoration: BoxDecoration(
            color: _isActive ? const Color(0xFF35373D) : null,
            gradient: _isActive
                ? null
                : const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF303238),
                      Color(0xFF2B2D31),
                    ],
                  ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0x0AFFFFFF)),
            boxShadow: [
              const BoxShadow(
                color: Color(0x40000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: widget.assetPath != null
                ? Image.asset(
                    widget.assetPath!,
                    width: 28,
                    height: 28,
                    color: widget.iconColor,
                    colorBlendMode: BlendMode.srcIn,
                  )
                : Icon(widget.icon, color: widget.iconColor, size: 24),
          ),
        ),
      ),
    );
  }
}
