import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'loginotp_mobile.dart';

class Login2Mobile extends StatefulWidget {
  const Login2Mobile({super.key});

  @override
  State<Login2Mobile> createState() => _Login2MobileState();
}

class _Login2MobileState extends State<Login2Mobile> {
  final TextEditingController _phoneController = TextEditingController();

  bool get _canContinue => _phoneController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07121A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Masukkan nomor telepon Anda',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF8E959B),
                  fontSize: 22,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 18),

              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    color: Color(0xFF8E959B),
                    fontSize: 14,
                    height: 1.5,
                  ),
                  children: [
                    TextSpan(
                      text:
                          'WhatsApp perlu memverifikasi nomor telepon Anda.\nBiaya operator mungkin berlaku. ',
                    ),
                    TextSpan(
                      text: 'Berapa nomor\ntelepon saya?',
                      style: TextStyle(
                        color: Color(0xFF25D366),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              InkWell(
                onTap: () {},
                child: Column(
                  children: [
                    Row(
                      children: const [
                        SizedBox(width: 84),
                        Text(
                          'Indonesia',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        Spacer(),
                        Icon(Icons.arrow_drop_down, color: Color(0xFF25D366)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(height: 1, color: const Color(0xFF25D366)),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 70,
                    child: TextField(
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                      decoration: const InputDecoration(
                        prefixText: '+ ',
                        prefixStyle: TextStyle(
                          color: Color(0xFF8E959B),
                          fontSize: 16,
                        ),
                        hintText: '+ 62',
                        hintStyle: TextStyle(color: Colors.white, fontSize: 16),
                        isDense: true,
                        contentPadding: EdgeInsets.only(bottom: 4),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF25D366)),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF25D366)),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) => setState(() {}),
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'Nomor telepon',
                        hintStyle: TextStyle(color: Color(0xFF8E959B)),
                        isDense: true,
                        contentPadding: EdgeInsets.only(bottom: 4),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF25D366)),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF25D366)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: _canContinue
                        ? () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => LoginOtpMobile(
                                  phoneNumber: _formattedPhoneNumber,
                                ),
                              ),
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366),
                      disabledBackgroundColor: const Color(0xFF202A33),
                      foregroundColor: Colors.black,
                      disabledForegroundColor: const Color(0xFF60676D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Berikutnya',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _formattedPhoneNumber {
    final digits = _phoneController.text.trim();
    if (digits.startsWith('0')) {
      return digits;
    }
    return '0$digits';
  }
}
