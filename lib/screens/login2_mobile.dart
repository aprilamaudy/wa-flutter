import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'mobile_screen.dart';

class Login2Mobile extends StatelessWidget {
  const Login2Mobile({super.key});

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
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const MobileScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF202A33),
                      disabledBackgroundColor: const Color(0xFF202A33),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Berikutnya',
                      style: TextStyle(color: Color(0xFF60676D), fontSize: 16),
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
}
