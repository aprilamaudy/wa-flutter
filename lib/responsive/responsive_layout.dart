import 'package:flutter/material.dart';
import '../screens/login_desktop.dart';
import '../screens/login1_mobile.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          return const LoginDesktop();
        }
        return const Login1Mobile();
      },
    );
  }
}
