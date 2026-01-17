
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resource/sizes/app_sizes.dart';
import '../resource/sizes/app_styles.dart';
import '../theme/theme.dart';

class CustomBottom extends StatelessWidget {
  final String text;
  final bool isLoading;
  final VoidCallback onPressed;

   CustomBottom({
    required this.text,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 330.w,
      height: 56.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.primary,
          foregroundColor: context.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppSizes.instance.mediumRadius,
            ),
          ),
          elevation: 0,
        ),
        child: isLoading
            ?  SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              context.onPrimary,
            ),
          ),
        )
            : Text(
          text,
          style: AppStyles.instance.mediumBoldText
              .copyWith(color: context.onPrimary),
        ),
      ),
    );
  }
}


