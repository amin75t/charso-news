import 'package:charso_news/core/theme/app_theme.dart';
import 'package:charso_news/core/widgets/custom_button.dart';
import 'package:charso_news/features/auth/presentation/widgets/auth_footer.dart';
import 'package:charso_news/features/auth/presentation/widgets/auth_logo.dart';
import 'package:charso_news/features/auth/presentation/widgets/otp_input_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({super.key});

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
              top: 136 - MediaQuery.of(context).padding.top,
              child: const AuthLogo(),
            ),

            // Frame 1597886298 (centered frame)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0),
                child: SizedBox(
                  width: 312,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Label: کد تایید
                      const Text(
                        'کد تایید',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontFamily: 'Ray',
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          height: 24 / 16,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      
                      // OTP Input (5 boxes)
                      OtpInputField(
                        onCompleted: (otp) {
                          // TODO: Automatically send to next page
                          print("OTP Completed: $otp");
                        },
                      ),
                      const SizedBox(height: 22),

                      // Resend text: ارسال مجدد کد تا ۰۲:۰۰
                      const Text(
                        'ارسال مجدد کد تا ۰۲:۰۰',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Ray',
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          height: 24 / 16,
                          decoration: TextDecoration.underline,
                          color: AppTheme.textHint,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Submit Button: تایید
                      CustomButton(
                        text: 'تایید',
                        fontSize: 16,
                        onPressed: () {
                          // TODO: Verify OTP
                        },
                      ),
                      const SizedBox(height: 8),

                      // Secondary Button: تغییر شماره موبایل
                      TextButton(
                        onPressed: () => context.go('/login'),
                        style: TextButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'تغییر شماره موبایل',
                          style: TextStyle(
                            fontFamily: 'Ray',
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            height: 26 / 16,
                            color: AppTheme.textPrimary,
                          ),
                        ),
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
