import 'package:charso_news/core/theme/app_theme.dart';
import 'package:charso_news/core/widgets/custom_button.dart';
import 'package:charso_news/core/widgets/custom_text_field.dart';
import 'package:charso_news/features/auth/presentation/widgets/auth_footer.dart';
import 'package:charso_news/features/auth/presentation/widgets/auth_header.dart';
import 'package:charso_news/features/auth/presentation/widgets/auth_logo.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // Logo (top: 136px)
            Positioned(
              top:
                  136 -
                  MediaQuery.of(context).padding.top, // Adjust for SafeArea
              child: const AuthLogo(),
            ),

            // Frame 1597886299 (centered frame)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  width: 312,
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min, // Wrap content to allow centering
                    children: [
                      const AuthHeader(),
                      const SizedBox(height: 24),
                      CustomTextField(
                        label: 'شماره موبایل',
                        hintText: 'مثلاً 09172717133',
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 24),
                      CustomButton(
                        height: 50,
                        text: 'ارسال کد',
                        onPressed: () {
                          context.go('/otp');
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer (bottom: 18px)
            const Positioned(
              bottom: 18,
              left: 0,
              right: 0,
              child: AuthFooter(),
            ),
          ],
        ),
      ),
    );
  }
}
