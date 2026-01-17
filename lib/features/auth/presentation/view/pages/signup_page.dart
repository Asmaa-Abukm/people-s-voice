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

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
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

    // Handle signup success
    if (provider.signupStatus == ControllerStatus.loaded) {
      provider.signupStatus = ControllerStatus.initial; // Reset immediately
      AppNavigator.instance.push(name: RouteConst.login);
      return;
    }

    // Handle signup error
    if (provider.signupStatus == ControllerStatus.error &&
        provider.signupError != null) {
      final errorMessage = provider.signupError!.message;
      provider.signupError = null;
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
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                    Image.asset(
                      'assets/images/login.png',
                      width: 178,
                      height: 70,
                    ),

                    SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                    Text(
                      LocaleKeys.create_account.tr(),
                      style: AppStyles.instance.largeText.copyWith(
                        fontSize: 24,
                      ),
                    ),

                    SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                    // First Name
                    Row(
                      children: [
                        CustomTextFormField(
                          width: 148,
                          hintText: LocaleKeys.first_name.tr(),
                          controller: _firstNameController,

                          validationCallback: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return LocaleKeys.enter_first_name.tr();
                            }
                            return null;
                          },
                        ),
                        SizedBox(width: 12),

                        CustomTextFormField(
                          width: 148,

                          hintText: LocaleKeys.last_name.tr(),
                          controller: _lastNameController,

                          validationCallback: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return LocaleKeys.enter_last_name.tr();
                            }
                            return null;
                          },
                        ),
                      ],
                    ),

                    // Last Name

                    // Phone or Email
                    CustomTextFormField(
                      hintText: LocaleKeys.email_or_phone.tr(),
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,

                      validationCallback: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return LocaleKeys.enter_email_or_phone.tr();
                        }
                        return null;
                      },
                    ),
                    CustomTextFormField(
                      hintText: LocaleKeys.phone.tr(),
                      controller: _phoneController,
                      keyboardType: TextInputType.emailAddress,

                      validationCallback: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return LocaleKeys.enter_email_or_phone.tr();
                        }
                        return null;
                      },
                    ),

                    // Password
                    CustomTextFormField(
                      hintText: LocaleKeys.password.tr(),
                      controller: _passwordController,
                      obscureText: _obscurePassword,

                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: context.textSecondary,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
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

                    // Confirm Password
                    CustomTextFormField(
                      hintText: LocaleKeys.confirm_password.tr(),
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,

                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: context.textSecondary,
                        ),
                        onPressed: () {
                          setState(
                            () => _obscureConfirmPassword =
                                !_obscureConfirmPassword,
                          );
                        },
                      ),
                      validationCallback: (value) {
                        if (value == null || value.isEmpty) {
                          return LocaleKeys.confirm_password.tr() + ' ' + LocaleKeys.empty.tr();
                        }
                        if (value != _passwordController.text) {
                          return LocaleKeys.password_not_match.tr();
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: AppSizes.instance.extraLargeMargin),

                    // Submit Button — Using CustomBottom
                    Consumer<AuthProvider>(
                      builder: (context, provider, child) {
                        final isLoading = provider.signupStatus == ControllerStatus.loading;

                        return CustomBottom(
                          text: LocaleKeys.create_account.tr(),
                          isLoading: isLoading,
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await provider.signup(
                                email: _emailController.text.trim(),
                                phone: _phoneController.text.trim(),
                                password: _passwordController.text,
                                firstName: _firstNameController.text.trim(),
                                lastName: _lastNameController.text.trim(),
                              );
                            }
                          },
                        );
                      },
                    ),

                    SizedBox(height: AppSizes.instance.largeMargin),

                    // Navigate to Login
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
                          onPressed: () => AppNavigator.instance.pop(),
                          child: Text(
                            LocaleKeys.login.tr(),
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
}
