import 'dart:async';
import 'package:flutter/material.dart';
import 'package:people_voice/core/enums/shared_preferences_keys.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/managers/shared_preferences/sharedPreferences_manager.dart';
import 'package:people_voice/core/resource/constants/route_const.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/locale/language_provider.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _rippleController;

  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<double> _rippleAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnimations();
    _initializeLanguage();
    _navigateToNext();
  }

  void _initializeLanguage() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
        await languageProvider.initializeLanguage(context);
      }
    });
  }

  void _setupAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _rippleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _logoFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _logoScaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );

    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );
  }

  void _startAnimations() {
    _fadeController.forward();
    _scaleController.forward();
    _rippleController.repeat();
  }

  void _navigateToNext() async {
    Timer(const Duration(seconds: 3), () async {
      if (mounted) {
        // Check if token exists
        final token = SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.token,
        );

        // Navigate based on token existence
        if (token != null && token.isNotEmpty) {
          // User is logged in, go to home
          AppNavigator.instance.pushReplacementAll(name: RouteConst.home);
        } else {
          // User is not logged in, go to login
          AppNavigator.instance.pushReplacementAll(name: RouteConst.login);
        }
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(
        builder: (context) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  context.primary, // Primary color
                  context.secondary, // Secondary color
                  context.primary, // Primary color again
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: Stack(
              children: [
            // Animated background particles
            ...List.generate(5, (index) => _buildParticle(context, index)),

            // Ripple effects
            _buildRippleEffects(context),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with animations
                  Builder(
                    builder: (ctx) {
                      return AnimatedBuilder(
                        animation: Listenable.merge([
                          _fadeController,
                          _scaleController,
                        ]),
                        builder: (context, child) {
                          return FadeTransition(
                            opacity: _logoFadeAnimation,
                            child: ScaleTransition(
                              scale: _logoScaleAnimation,
                              child: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: ctx.onPrimary.withOpacity(0.3),
                                      blurRadius: 30,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  width: 150,
                                  height: 150,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  // App name with fade animation
                  Builder(
                    builder: (ctx) {
                      return AnimatedBuilder(
                        animation: _textFadeAnimation,
                        builder: (context, child) {
                          return FadeTransition(
                            opacity: _textFadeAnimation,
                            child: Column(
                              children: [
                                Text(
                                  'صوت الشعب',
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: ctx.onPrimary,
                                    letterSpacing: 2,
                                    shadows: [
                                      Shadow(
                                        color: ctx.shadowColor.withOpacity(0.3),
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "People's Voice",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w500,
                                    color: ctx.onPrimary.withOpacity(0.9),
                                    letterSpacing: 1.5,
                                    shadows: [
                                      Shadow(
                                        color: ctx.shadowColor.withOpacity(0.3),
                                        blurRadius: 8,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),

            // Loading indicator at the bottom
            Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: Builder(
                builder: (ctx) {
                  return AnimatedBuilder(
                    animation: _textFadeAnimation,
                    builder: (context, child) {
                      return FadeTransition(
                        opacity: _textFadeAnimation,
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(ctx.onPrimary),
                            strokeWidth: 3,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildParticle(BuildContext context, int index) {
    return AnimatedBuilder(
      animation: _rippleController,
      builder: (ctx, child) {
        final delay = index * 0.2;
        final animationValue = (_rippleController.value + delay) % 1.0;

        return Positioned(
          left: (index * 80.0) % MediaQuery.of(context).size.width,
          top: (index * 100.0) % MediaQuery.of(context).size.height,
          child: Opacity(
            opacity: (1 - animationValue) * 0.3,
            child: Transform.scale(
              scale: animationValue,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.onPrimary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRippleEffects(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _rippleAnimation,
        builder: (ctx, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              // Multiple ripple circles
              ...List.generate(3, (index) {
                final delay = index * 0.3;
                final animationValue = (_rippleAnimation.value - delay).clamp(
                  0.0,
                  1.0,
                );
                final opacity = (1 - animationValue) * 0.2;
                final scale = 0.5 + (animationValue * 1.5);

                return Opacity(
                  opacity: opacity,
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.onPrimary,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
