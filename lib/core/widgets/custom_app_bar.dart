import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onNotificationTap;
  final VoidCallback? onMenuTap;
  final String? title;
  final PreferredSizeWidget? bottom;

  const CustomAppBar({
    super.key,
    this.onNotificationTap,
    this.onMenuTap,
    this.title,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.background,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: title != null
          ? Text(
              title!,
              style: AppStyles.instance.largeBoldText.copyWith(
                color: context.textPrimary,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Notification Icon
                GestureDetector(
                  onTap: onNotificationTap,
                  child: Icon(
                    Icons.notifications,
                    color: context.yellow,
                    size: 26,
                  ),
                ),

                // Logo Image
                Image.asset(
                  'assets/images/login.png',
                  width: 120.w,
                  height: 40.h,
                  fit: BoxFit.contain,
                ),

                // Hamburger Menu
                GestureDetector(
                  onTap: onMenuTap,
                  child: Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.menu, color: context.onSurface, size: 26),
                  ),
                ),
              ],
            ),
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize {
    if (bottom != null) {
      return Size.fromHeight(56.h + bottom!.preferredSize.height);
    }
    return Size.fromHeight(56.h);
  }
}
