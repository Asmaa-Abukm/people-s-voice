import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';

class OtpInputWidget extends StatelessWidget {
  final List<TextEditingController> controllers;
  final Function(String)? onCompleted;

  const OtpInputWidget({
    super.key,
    required this.controllers,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        6,
        (index) => _buildOtpField(context, index),
      ),
    );
  }

  Widget _buildOtpField(BuildContext context, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      width: 45.w,
      height: 76.h,
      decoration: BoxDecoration(
        color: context.inputBackground,
        borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
        border: Border.all(
          color: context.primary.withOpacity(0.21),
          width: AppSizes.instance.thinBorder,
        ),
      ),
      child: Center(
        child: TextField(
          controller: controllers[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: AppStyles.instance.regularText.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: context.textPrimary,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              // Move to next field
              if (index < 5) {
                FocusScope.of(context).nextFocus();
              } else {
                // Last field - check if all fields are filled
                _checkCompletion();
              }
            } else {
              // Move to previous field
              if (index > 0) {
                FocusScope.of(context).previousFocus();
              }
            }
          },
        ),
      ),
    );
  }

  void _checkCompletion() {
    String otp = controllers.map((controller) => controller.text).join();
    if (otp.length == 6 && onCompleted != null) {
      onCompleted!(otp);
    }
  }
}

