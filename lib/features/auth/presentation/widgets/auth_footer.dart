import 'package:charso_news/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: RichText(
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        text: TextSpan(
          style: AppTheme.footerText,
          children: const [
            TextSpan(text: 'با ورود به اپلیکیشن '),
            TextSpan(
              text: 'قوانین و مقررات',
              style: TextStyle(color: AppTheme.accentRed),
            ),
            TextSpan(text: ' و '),
            TextSpan(
              text: 'حریم خصوصی',
              style: TextStyle(color: AppTheme.accentRed),
            ),
            TextSpan(text: ' را میپذیرید'),
          ],
        ),
      ),
    );
  }
}
