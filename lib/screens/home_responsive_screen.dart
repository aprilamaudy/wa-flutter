import 'package:flutter/material.dart';
import 'desktop_screen.dart';
import 'mobile_screen.dart';

class HomeResponsiveScreen extends StatelessWidget {
  const HomeResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width > 800) {
      return const DesktopScreen();
    }
    return const MobileScreen();
  }
}
