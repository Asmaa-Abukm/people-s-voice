import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/resource/constants/route_const.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/widgets/custom_botton.dart';
import 'package:people_voice/core/widgets/otp_input_widget.dart';
import 'package:people_voice/features/auth/presentation/provider/auth_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../generated/locale_keys.g.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  AuthProvider? _provider;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _provider = Provider.of<AuthProvider>(context, listen: false);
        _provider?.addListener(_handleProviderChanges);
      }
    });
  }

  void _handleProviderChanges() {
    if (!mounted || _provider == null) return;

    final provider = _provider!;

    // Handle verify OTP success
    if (provider.verifyOtpStatus == ControllerStatus.loaded) {
      provider.verifyOtpStatus = ControllerStatus.initial; // Reset immediately
      AppNavigator.instance.pushReplacementAll(name: RouteConst.home);
      return;
    }

    // Handle verify OTP error
    if (provider.verifyOtpStatus == ControllerStatus.error &&
        provider.verifyOtpError != null) {
      final errorMessage = provider.verifyOtpError!.message;
      provider.verifyOtpError = null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: context.errorWithoutListen,
        ),
      );
    }
  }

  @override
  void dispose() {
    _provider?.removeListener(_handleProviderChanges);
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  String _getOtp() {
    return _otpControllers.map((controller) => controller.text).join();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.background,
      body: SafeArea(
        child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.instance.largePadding,
              ),
              child: Column(
                children: [
                  SizedBox(height: AppSizes.instance.extraLargeMargin),

                  // Back Button
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => AppNavigator.instance.pop(),
                      child: Container(
                        width: 38.w,
                        height: 38.h,
                        decoration: BoxDecoration(
                          color: context.cardBackground,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: [
                            BoxShadow(
                              color: context.shadowColor.withOpacity(0.05),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                            BoxShadow(
                              color: context.shadowColor.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(-2, 2),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: context.textPrimary,
                          size: 24,
                        ),
                      ),
                    ),
                  ),


                  SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                  // Message
                  Text(
                    LocaleKeys.otp_sent.tr(),
                    style: AppStyles.instance.largeText.copyWith(

                      fontSize: 24
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                  // OTP Input Fields
                  OtpInputWidget(
                    controllers: _otpControllers,
                    onCompleted: (otp) {
                      final otp = _getOtp();
                      if (otp.length == 6 && _provider != null) {
                        _provider!.verifyOtp(otp: otp);
                      }
                    },
                  ),

                  SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                  // Verify Button
                  Consumer<AuthProvider>(
                    builder: (context, provider, child) {
                      final isLoading = provider.verifyOtpStatus == ControllerStatus.loading;

                      return CustomBottom(
                        text: LocaleKeys.confirm.tr(),
                        isLoading: isLoading,
                        onPressed: () async {
                          final otp = _getOtp();
                          if (otp.length == 6) {
                            await provider.verifyOtp(otp: otp);
                          }
                        },
                      );
                    },
                  ),

                  SizedBox(height: AppSizes.instance.largeMargin),

                  // Resend Code
                  TextButton(
                    onPressed: () {
                      // TODO: Implement resend OTP
                    },
                    child: Text(
                      LocaleKeys.resend_code.tr(),
                      style: AppStyles.instance.regularText.copyWith(
                        color: context.primary,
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

