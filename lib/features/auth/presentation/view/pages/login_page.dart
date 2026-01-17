import 'package:flutter/material.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/resource/constants/route_const.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/widgets/custom_text_form_field.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:people_voice/features/auth/presentation/provider/auth_provider.dart';
import 'package:provider/provider.dart';

import '../../../../../core/widgets/custom_botton.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneOrEmailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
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

    // Handle login success
    if (provider.loginStatus == ControllerStatus.loaded) {
      provider.loginStatus = ControllerStatus.initial; // Reset immediately
      AppNavigator.instance.push(name: RouteConst.otp);
      return;
    }

    // Handle login error
    if (provider.loginStatus == ControllerStatus.error &&
        provider.loginError != null) {
      final errorMessage = provider.loginError!.message;
      provider.loginError = null;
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
    _phoneOrEmailController.dispose();
    _passwordController.dispose();
    super.dispose();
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
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: AppSizes.instance.extraLargeMargin),

                    _buildHeader(),

                    SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                    Text(
                      LocaleKeys.login.tr(),
                      style: AppStyles.instance.largeText.copyWith(
                        fontSize: 24,
                      ),
                    ),

                    SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                    CustomTextFormField(
                      hintText: LocaleKeys.email_or_phone.tr(),
                      controller: _phoneOrEmailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Icon(
                        Icons.phone_android_outlined,
                        color: context.textSecondary,
                      ),
                      validationCallback: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return LocaleKeys.enter_email_or_phone.tr();
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: AppSizes.instance.largePadding),

                    CustomTextFormField(
                      hintText: LocaleKeys.password.tr(),
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: context.textSecondary,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: context.textSecondary,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      validationCallback: (value) {
                        if (value == null || value.isEmpty) {
                          return LocaleKeys.enter_password.tr();
                        }
                        if (value.length < 6) {
                          return LocaleKeys.password_min_length.tr();
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: AppSizes.instance.mediumPadding),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          LocaleKeys.forgot_password.tr(),
                          style: AppStyles.instance.regularText.copyWith(
                            color: context.primary,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: AppSizes.instance.extraLargeMargin),

                    Consumer<AuthProvider>(
                      builder: (context, provider, child) {
                        final isLoading = provider.loginStatus == ControllerStatus.loading;
                        return CustomBottom(
                          text: LocaleKeys.login.tr(),
                          isLoading: isLoading,
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await provider.login(
                                phoneOrEmail: _phoneOrEmailController.text.trim(),
                                password: _passwordController.text,
                              );
                            }
                          },
                        );
                      },
                    ),

                    SizedBox(height: AppSizes.instance.largeMargin),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          LocaleKeys.no_account.tr(),
                          style: AppStyles.instance.regularText.copyWith(
                            color: context.textSecondary,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            AppNavigator.instance.push(name: RouteConst.signup);
                          },
                          child: Text(
                            LocaleKeys.create_account.tr(),
                            style: AppStyles.instance.regularBoldText.copyWith(
                              color: context.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Image.asset('assets/images/login.png', width: 178, height: 70),
      ],
    );
  }
}
