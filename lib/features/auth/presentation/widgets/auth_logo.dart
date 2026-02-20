import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: SvgPicture.asset(
          'assets/images/logo.svg',
          errorBuilder: (context, error, stackTrace) => const Icon(
            Icons.account_circle,
            size: 80,
            color: Color(0xFF1D3557),
          ),
        ),
      ),
    );
  }
}
