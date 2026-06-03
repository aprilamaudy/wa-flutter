import 'package:flutter/material.dart';

class Chat {
  final String name;
  final String message;
  final String time;
  final int unreadCount;
  final bool isPinned;
  final bool isMuted;
  final bool hasStatus;
  final String? messageIconAsset;
  final String? avatarUrl;
  final Color avatarBgColor;

  Chat({
    required this.name,
    required this.message,
    required this.time,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isMuted = false,
    this.hasStatus = false,
    this.messageIconAsset,
    this.avatarUrl,
    this.avatarBgColor = const Color(0xFFB0BEC5),
  });
}

// ISI CHAT SUPER LENGKAP SESUAI SEMUA SCREENSHOT
final List<Chat> chatList = [
  Chat(
    name: 'm',
    message: '🖼️ Selamat, Kamu berhasil klaim voucher 35%....',
    time: '13.37',
    isPinned: true,
    hasStatus: true,
    messageIconAsset: 'lib/assets/image/chatgallery.png',
    avatarUrl: 'lib/assets/image/foto m.png', // Pakai foto m.png
  ),
  Chat(
    name: 'TEKNIK INFORMATIKA 2024',
    message: '+62 815-4305-0693: siap',
    time: '15.46',
    unreadCount: 74,
    isMuted: true,
    avatarUrl: 'lib/assets/image/teknikinformatika.png',
  ),
  Chat(
    name: 'WhatsApp',
    message: 'Baru: Buat dan bagikan gambar AI ke status ✨...',
    time: '01/05/26',
    unreadCount: 25,
    avatarUrl: 'lib/assets/image/whatsapp.png',
  ),
  Chat(
    name: 'Kopi Kenangan Loyalty',
    message: 'Promo Kopi Kenangan Lengkapi profil dan dapatka...',
    time: '01/05/26',
    avatarUrl: 'lib/assets/image/kopken.png',
  ),
  Chat(
    name: 'IM3',
    message: '📣PAY DAY COMINGG!!! Waktunya isi kembali...',
    time: '28/04/26',
    unreadCount: 21,
    avatarUrl: 'lib/assets/image/indosat.png',
  ),
  Chat(
    name: '+62 851-1726-7701',
    message: 'Assalamualaikum dan selamat pagi kak... Ijin me...',
    time: '06/04/26',
    avatarUrl: 'lib/assets/image/komdigi.png',
  ),
  Chat(
    name: '+62 851-1728-7704',
    message: 'Hai Digiers! 👋 Selamat! Kamu diterima seba...',
    time: '31/03/26',
    avatarUrl: 'lib/assets/image/kominfo.png',
  ),
  Chat(
    name: 'Qpon',
    message: '900142 adalah kode verifikasi Anda. Demi keaman...',
    time: '09/02/26',
    // Kosongkan avatarUrl jika tidak ada fotonya, otomatis pakai inisial
    avatarUrl: 'lib/assets/image/qqpon.jpeg',
  ),
  Chat(
    name: 'GoPay',
    message: '2108 adalah kode verifikasi Anda. Demi keama...',
    time: '06/09/25',
    unreadCount: 2,
    avatarUrl: 'lib/assets/image/gopay.png',
  ),
  Chat(
    name: 'Anson Notif',
    message: 'Pengingat: Kode Transaksi Anda adalah [Tiger]...',
    time: '10/08/25',
    unreadCount: 1,
    avatarUrl: 'lib/assets/image/anson.png',
  ),
  Chat(
    name: 'DANA OTP',
    message: '5457 adalah kode verifikasi Anda. Demi keama...',
    time: '30/07/25',
    unreadCount: 2,
    avatarUrl: 'lib/assets/image/dana.png',
  ),
  Chat(
    name: 'Kalla Friends',
    message: 'Mohon maaf dikarenakan kami masih belum mener...',
    time: '20/06/25',
    avatarUrl: 'lib/assets/image/kalla.png',
  ),
  Chat(
    name: 'Marugame Udon',
    message: '731962 is your verification code. For your secur...',
    time: '28/02/25',
    unreadCount: 2,
    avatarUrl: 'lib/assets/image/merugame.png',
  ),
  Chat(
    name: 'IM3 Survey',
    message: '🖼️ Survey Kepuasan Internet Terima kasih sela...',
    time: '15/02/25',
    unreadCount: 2,
    messageIconAsset: 'lib/assets/image/chatgallery.png',
    avatarUrl: 'lib/assets/image/im3.png', // Pastikan namanya sesuai
  ),
  Chat(
    name: 'GoPay',
    message: '737983 adalah kode verifikasi Anda. Demi keama...',
    time: '19/01/25',
    avatarUrl: 'lib/assets/image/gopay.png',
  ),
  Chat(
    name: 'OVO OTP',
    message: 'Berikut ini link verifikasi Anda: https://ovo.id/app/lo...',
    time: '17/01/25',
    avatarUrl: 'lib/assets/image/ovo.png',
  ),
  Chat(
    name: '+62 882-0228-13687',
    message: '🖼️ 🌧️NOVEMBER RAIN ALA SOBAT AJITZU🌧️ Hal...',
    time: '12/11/24',
    messageIconAsset: 'lib/assets/image/chatgallery.png',
    avatarUrl: 'lib/assets/image/ajici.png',
  ),
  Chat(
    name: 'ShopeePay OTP',
    message: 'OTP ShopeePay: JANGAN BAGIKAN kode ini kepad...',
    time: '14/09/24',
    avatarUrl: 'lib/assets/image/shoope.png', // Di screenshot namanya shope.png
  ),
];
