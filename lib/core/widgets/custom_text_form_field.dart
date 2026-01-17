import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText;
  final double height;
  final double width;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? errorText;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final bool readOnly;
  final int? maxLines;
  final TextAlign textAlign;
  final String? Function(String?)? validationCallback;

   CustomTextFormField({
    super.key,
    this.hintText,
    this.controller,
    this.height=56,
    this.width=330,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.errorText,
    this.keyboardType,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.maxLines = 1,
    this.textAlign = TextAlign.right,
    this.validationCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: height.h,
            width: width.w,
            // decoration: BoxDecoration(
            //   color: context.inputBackground,
            //   borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
            //   border: Border.all(
            //     color: errorText != null
            //         ? context.error
            //         : context.primary.withOpacity(0.21),
            //     width: AppSizes.instance.thinBorder,
            //   ),
            // ),
            child: Center(
              child: TextFormField(
                controller: controller,
                obscureText: obscureText,
                keyboardType: keyboardType,
                onChanged: onChanged,
                onTap: onTap,
                readOnly: readOnly,
                maxLines: maxLines,
                textAlign: textAlign,
                validator: (value) {
                  if (validationCallback != null) {
                    return validationCallback!(value);
                  }
                  return null;
                },
                style: AppStyles.instance.regularText.copyWith(
                  color: context.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: AppStyles.instance.regularText.copyWith(
                    color: context.inputHint,
                  ),
                  prefixIcon: prefixIcon,
                  suffixIcon: suffixIcon,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: AppSizes.instance.mediumPadding,
                    vertical: AppSizes.instance.mediumPadding,
                  ),
                ),
              ),
            ),
          ),
          if (errorText != null) ...[
            SizedBox(height: AppSizes.instance.tinyPadding),
            Padding(
              padding: EdgeInsets.only(
                right: AppSizes.instance.smallPadding,
              ),
              child: Text(
                errorText!,
                style: AppStyles.instance.smallText.copyWith(
                  color: context.error,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

