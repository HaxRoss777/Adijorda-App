import 'package:adijorda/src/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<CircleData> _circles = [];
  final Random _random = Random();
  final int _maxCircles = 20;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    // Inicializar círculos
    _initializeCircles();
  }

  void _initializeCircles() {
    for (int i = 0; i < _maxCircles; i++) {
      _addCircle();
    }
  }

  void _addCircle() {
    final circle = CircleData(
      size: _random.nextDouble() * 60 + 20, // Tamaño entre 20 y 80
      x: _random.nextDouble(),
      y: _random.nextDouble(),
      opacity: _random.nextDouble() * 0.6 + 0.2, // Opacidad entre 0.2 y 0.8
      delay: _random.nextDouble() * 2, // Retardo aleatorio hasta 2 segundos
    );

    _circles.add(circle);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Stack(
        children: [
          // Círculos animados de fondo
          ..._circles.map((circle) {
            return Positioned(
              left: circle.x * MediaQuery.of(context).size.width,
              top: circle.y * MediaQuery.of(context).size.height,
              child: AnimatedCircle(
                size: circle.size,
                opacity: circle.opacity,
                delay: circle.delay,
              ),
            );
          }).toList(),

          // Contenido principal centrado
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: Text(
                'ADIJORDA',
                style: TextStyle(
                  fontSize: 40,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CircleData {
  final double size;
  final double x;
  final double y;
  final double opacity;
  final double delay;

  CircleData({
    required this.size,
    required this.x,
    required this.y,
    required this.opacity,
    required this.delay,
  });
}

class AnimatedCircle extends StatefulWidget {
  final double size;
  final double opacity;
  final double delay;

  const AnimatedCircle({
    super.key,
    required this.size,
    required this.opacity,
    required this.delay,
  });

  @override
  State<AnimatedCircle> createState() => _AnimatedCircleState();
}

class _AnimatedCircleState extends State<AnimatedCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500 + (widget.delay * 1000).round()),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Iniciar animación después del delay
    Future.delayed(Duration(milliseconds: (widget.delay * 1000).round()), () {
      if (mounted) {
        _animationController.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value * widget.opacity,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
