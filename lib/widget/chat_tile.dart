import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class ChatTile extends StatelessWidget {
  final Chat chat;
  final bool isDarkMode;

  const ChatTile({super.key, required this.chat, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    Color textColor = isDarkMode ? Colors.white : Colors.black;
    Color subTextColor = isDarkMode
        ? const Color(0xFFAEBAC1)
        : Colors.grey[600]!;

    String initial = chat.name.isNotEmpty ? chat.name[0].toUpperCase() : '?';
    if (initial == '+') initial = '#';
    final displayMessage = chat.messageIconAsset == null
        ? chat.message
        : chat.message.replaceFirst(RegExp(r'^[^A-Za-z0-9+]+\s*'), '');

    return ListTile(
      leading: chat.hasStatus
          ? Container(
              width: 48,
              height: 48,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF25D366), width: 2),
              ),
              child: _buildAvatar(initial, radius: 20),
            )
          : _buildAvatar(initial),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              chat.name,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            chat.time,
            style: TextStyle(
              color: chat.unreadCount > 0
                  ? const Color(0xFF25D366)
                  : subTextColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
      subtitle: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                if (chat.messageIconAsset != null) ...[
                  Image.asset(
                    chat.messageIconAsset!,
                    width: 14,
                    height: 14,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Text(
                    displayMessage,
                    style: TextStyle(color: subTextColor, fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          if (chat.isMuted) ...[
            const SizedBox(width: 4),
            Icon(Icons.volume_off, size: 16, color: subTextColor),
          ],
          if (chat.isPinned) ...[
            const SizedBox(width: 4),
            Icon(Icons.push_pin, size: 16, color: subTextColor),
          ],
          if (chat.unreadCount > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF25D366),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                chat.unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
      onTap: () {},
    );
  }

  Widget _buildAvatar(String initial, {double radius = 24}) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: chat.avatarUrl == null
          ? chat.avatarBgColor
          : Colors.transparent,
      child: chat.avatarUrl != null
          ? ClipOval(
              child: Image.asset(
                chat.avatarUrl!,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) =>
                    const Icon(Icons.person, color: Colors.white),
              ),
            )
          : (initial == '#'
                ? const Icon(Icons.person, color: Colors.white)
                : Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  )),
    );
  }
}
