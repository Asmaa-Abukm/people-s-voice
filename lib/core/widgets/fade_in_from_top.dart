import 'package:flutter/cupertino.dart';
enum AnimationDirection { fromTop, fromBottom, fromStart, fromEnd }

class AnimatedFadeInWithDirection extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final AnimationDirection? direction;
  final Duration speed;
  final bool hide;

  const AnimatedFadeInWithDirection({
    required this.child,
    required this.delay,
    this.direction,
    this.speed = const Duration(milliseconds: 500),
    this.hide = false,
    Key? key,
  }) : super(key: key);

  @override
  _AnimatedFadeInWithDirectionState createState() =>
      _AnimatedFadeInWithDirectionState();
}

class _AnimatedFadeInWithDirectionState
    extends State<AnimatedFadeInWithDirection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _transformAnimation;
  late Animation<double> _opacityAnimation;
  double beginX = 0.0;
  double beginY = 0.0;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _setAnimations(); // الآن يتم استدعاؤها بعد توفر Directionality
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.speed,
    );
    Future.delayed(widget.delay, () {
      if (mounted && !widget.hide) {
        _controller.forward();
      }
    });
  }

  void _setAnimations() {
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    final textDirection = Directionality.of(context);
    switch (widget.direction) {
      case AnimationDirection.fromTop:
        beginY = -100.0;
        break;
      case AnimationDirection.fromBottom:
        beginY = 100.0;
        break;
      case AnimationDirection.fromStart:
        beginX = textDirection == TextDirection.rtl ? 100.0 : -100.0;
        break;
      case AnimationDirection.fromEnd:
        beginX = textDirection == TextDirection.rtl ? -100.0 : 100.0;
        break;
      case null:
        beginX = 0.0;
        beginY = 0.0;
    }

    _transformAnimation = Tween<Offset>(
      begin: Offset(beginX, beginY),
      end: Offset(0.0, 0.0),
    ).animate(_controller);
  }

  @override
  void didUpdateWidget(covariant AnimatedFadeInWithDirection oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.direction != widget.direction) {
      _setAnimations(); // Reinitialize animations
    }

    if (widget.hide) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.direction == null
        ? widget.child
        : AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            _transformAnimation.value.dx,
            _transformAnimation.value.dy,
          ),
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: widget.child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
