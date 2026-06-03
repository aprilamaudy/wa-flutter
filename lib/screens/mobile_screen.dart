import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../widget/chat_tile.dart';

class MobileScreen extends StatelessWidget {
  const MobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildChatInterface(context);
  }

  Widget _buildChatInterface(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            color: Color(0xFF12B76A),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ColoredBox(
        color: Colors.white,
        child: Column(
          children: [
            // 1. Search Bar & Meta AI
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    hintText: 'Tanya Meta AI atau cari',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),

            // 2. List Chat
            Expanded(
              child: ListView.builder(
                itemCount: chatList.length + 3,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                      child: Row(
                        children: [
                          _buildFilterChip('Semua', true),
                          const SizedBox(width: 6),
                          _buildFilterChip('Belum dibaca 8', false),
                          const SizedBox(width: 6),
                          _buildFilterChip('Favorit', false),
                          const SizedBox(width: 6),
                          _buildFilterChip('Grup 1', false),
                          const SizedBox(width: 6),
                          _buildAddFilterChip(),
                        ],
                      ),
                    );
                  }

                  if (index == 1) {
                    return const _ArchivedTile();
                  }

                  if (index == chatList.length + 2) {
                    return const _EncryptionFooter();
                  }

                  return ChatTile(chat: chatList[index - 2], isDarkMode: false);
                },
              ),
            ),
          ],
        ),
      ),

      // ==========================================
      // 5. TOMBOL MENGAMBANG (DIPERBARUI SESUAI SCREENSHOT)
      // ==========================================
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Tombol 1: Meta AI
          FloatingActionButton(
            heroTag: 'meta_ai_btn',
            backgroundColor: Colors.white,
            elevation: 3,
            mini: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onPressed: () {},
            child: Image.asset(
              'lib/assets/sidebar/metai.png',
              width: 36,
              height: 36,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 14),

          // Tombol 2: Pesan Baru (Tombol Utama)
          FloatingActionButton(
            heroTag: 'new_chat_btn',
            backgroundColor: const Color(0xFF25D366),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            onPressed: () {},
            child: Image.asset(
              'lib/assets/sidebar/addkontak2_clean.png',
              width: 28,
              height: 28,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        items: [
          BottomNavigationBarItem(icon: _buildChatNavIcon(), label: 'Chat'),
          BottomNavigationBarItem(
            icon: _buildStatusNavIcon(),
            label: 'Pembaruan',
          ),
          BottomNavigationBarItem(
            icon: _buildNavAsset(
              'lib/assets/sidebar/komunitasv2_fit.png',
              size: 30,
            ),
            label: 'Komunitas',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.call_outlined),
            label: 'Panggilan',
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Chip(
      label: Text(label),
      labelPadding: const EdgeInsets.symmetric(horizontal: 6),
      padding: EdgeInsets.zero,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -3),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      backgroundColor: isSelected ? const Color(0xFFE8FADF) : Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? const Color(0xFF117C43) : Colors.black54,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        fontSize: 12,
      ),
      side: BorderSide(
        color: isSelected ? const Color(0xFFC7EBC1) : const Color(0xFFE0E0E0),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  Widget _buildAddFilterChip() {
    return Container(
      width: 34,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: const Icon(Icons.add, color: Colors.black54, size: 20),
    );
  }

  Widget _buildChatNavIcon() {
    return Container(
      width: 68,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFDDFDDF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Badge(
        label: const Text('8'),
        backgroundColor: const Color(0xFF25D366),
        offset: const Offset(8, -7),
        child: Image.asset(
          'lib/assets/sidebar/chatv3.png',
          width: 26,
          height: 26,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildStatusNavIcon() {
    return Badge(
      smallSize: 12,
      backgroundColor: const Color(0xFF25D366),
      offset: const Offset(4, -3),
      child: _buildNavAsset('lib/assets/sidebar/statusv2_fit.png'),
    );
  }

  Widget _buildNavAsset(String assetPath, {double size = 26}) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}

class _ArchivedTile extends StatelessWidget {
  const _ArchivedTile();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Padding(
        padding: EdgeInsets.only(left: 8.0, right: 8.0),
        child: Icon(Icons.archive_outlined, color: Color(0xFF54656F)),
      ),
      title: const Text(
        'Diarsipkan',
        style: TextStyle(
          color: Color(0xFF54656F),
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      trailing: const Text(
        '@',
        style: TextStyle(
          color: Color(0xFF25D366),
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      onTap: () {},
    );
  }
}

class _EncryptionFooter extends StatelessWidget {
  const _EncryptionFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      alignment: Alignment.center,
      child: const FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_outline, size: 14, color: Color.fromARGB(255, 77, 90, 97)),
            SizedBox(width: 6),
            Text(
              'Pesan pribadi Anda ',
              style: TextStyle(
                color: Color.fromARGB(255, 78, 91, 98),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'terenkripsi secara end-to-end',
              style: TextStyle(
                color: Color(0xFF128C7E),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
