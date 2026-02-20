import 'package:charso_news/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: const [
        Text(
          'ورود/ثبت نام',
          textAlign: TextAlign.right,
          style: AppTheme.heading1,
        ),
        SizedBox(height: 10),
        Text(
          'برای ورود یا ثبت نام شماره موبایل خود را وارد کنید',
          textAlign: TextAlign.right,
          style: AppTheme.bodyBold,
        ),
      ],
    );
  }
}
