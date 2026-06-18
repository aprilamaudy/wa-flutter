import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_responsive_screen.dart';
import 'login2_mobile.dart';

class LoginOtpMobile extends StatefulWidget {
  const LoginOtpMobile({
    super.key,
    required this.phoneNumber,
  });

  final String phoneNumber;

  @override
  State<LoginOtpMobile> createState() => _LoginOtpMobileState();
}

class _LoginOtpMobileState extends State<LoginOtpMobile> {
  final TextEditingController _codeController = TextEditingController();
  final FocusNode _codeFocusNode = FocusNode();
  Timer? _timer;
  int _secondsRemaining = 59;

  static const Color _background = Color(0xFF07121A);
  static const Color _textPrimary = Color(0xFFE5E7EB);
  static const Color _textSecondary = Color(0xFFB6BEC6);
  static const Color _green = Color(0xFF25D366);

  @override
  void initState() {
    super.initState();
    _startTimer();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _codeFocusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    _codeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert, color: _textSecondary),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 72),
                  const Text(
                    'Verifikasi nomor Anda',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 20),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        color: _textSecondary,
                        fontSize: 14,
                        height: 1.45,
                      ),
                      children: [
                        const TextSpan(
                          text:
                              'WhatsApp akan mengirim SMS berisi kode verifikasi ke\n',
                        ),
                        TextSpan(
                          text: widget.phoneNumber,
                          style: const TextStyle(
                            color: _textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const TextSpan(text: '. '),
                        const TextSpan(
                          text: 'Nomor salah?',
                          style: TextStyle(
                            color: _green,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Center(
                    child: GestureDetector(
                      onTap: () => _codeFocusNode.requestFocus(),
                      child: SizedBox(
                        width: 210,
                        height: 42,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            _buildCodeSlots(),
                            Positioned.fill(
                              child: Opacity(
                                opacity: 0.01,
                                child: TextField(
                                  controller: _codeController,
                                  focusNode: _codeFocusNode,
                                  autofocus: true,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(6),
                                  ],
                                  cursorColor: _green,
                                  style: const TextStyle(
                                    color: _textPrimary,
                                    fontSize: 20,
                                    letterSpacing: 18,
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    counterText: '',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                  onChanged: (value) {
                                    setState(() {});
                                    if (value.length == 6) {
                                      _timer?.cancel();
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const HomeResponsiveScreen(),
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Masukkan 6 digit kode',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 78),
                  Row(
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline,
                        color: _green,
                        size: 22,
                      ),
                      const SizedBox(width: 22),
                      const Expanded(
                        child: Text(
                          'Kirim ulang SMS',
                          style: TextStyle(
                            color: _textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        _formattedTime,
                        style: const TextStyle(
                          color: _textSecondary,
                          fontSize: 15,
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

  Widget _buildCodeSlots() {
    final code = _codeController.text;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        final isActive = index == code.length;
        final digit = index < code.length ? code[index] : '';

        return Container(
          width: 24,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.only(bottom: 5),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isActive ? _green : const Color(0xFF75808A),
                width: isActive ? 2 : 1,
              ),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            digit,
            style: const TextStyle(
              color: _textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      }),
    );
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_secondsRemaining <= 1) {
        timer.cancel();
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const Login2Mobile(),
          ),
        );
        return;
      }

      setState(() {
        _secondsRemaining--;
      });
    });
  }

  String get _formattedTime {
    final seconds = _secondsRemaining.toString().padLeft(2, '0');
    return '0.$seconds';
  }
}
