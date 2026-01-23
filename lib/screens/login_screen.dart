import 'package:flutter/material.dart';
import 'package:flutter/animation.dart';
import 'femme_form_screen.dart';
import 'homme_form_screen.dart';
import 'dart:math';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _titleAnimation;
  late Animation<double> _circleAnimation;
  late Animation<double> _buttonAnimation;
  late Animation<Color?> _gradientAnimation;
  
  int _selectedGender = 0; // 0: none, 1: femme, 2: homme

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _titleAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );
    
    _circleAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.6, curve: Curves.elasticOut),
      ),
    );
    
    _buttonAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.8, curve: Curves.easeOutBack),
      ),
    );
    
    _gradientAnimation = ColorTween(
      begin: const Color(0xFFF7CBCA).withOpacity(0.3),
      end: const Color(0xFFB6D7A8).withOpacity(0.7),
    ).animate(_controller);
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onGenderHover(int gender) {
    setState(() {
      _selectedGender = gender;
    });
  }

  void _onGenderLeave() {
    setState(() {
      _selectedGender = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0A0A0A),
              const Color(0xFF1A1A1A),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Effets de particules animées
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: ParticlePainter(
                      time: _controller.value * 1000,
                      selectedColor: _selectedGender == 1 
                        ? const Color(0xFFF7CBCA)
                        : _selectedGender == 2
                          ? const Color(0xFFB6D7A8)
                          : Colors.white,
                    ),
                  );
                },
              ),
            ),
            
            // Effets de lumière
            Positioned(
              top: -100,
              right: -100,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.5 + _controller.value * 0.5,
                    child: Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            _gradientAnimation.value!.withOpacity(0.1),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Contenu principal
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    
                    // Titre animé
                    AnimatedBuilder(
                      animation: _titleAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, (1 - _titleAnimation.value) * -50),
                          child: Opacity(
                            opacity: _titleAnimation.value,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Bienvenue sur',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w300,
                                    color: const Color(0xFFF7CBCA),
                                    letterSpacing: 6,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ShaderMask(
                                  shaderCallback: (bounds) {
                                    return LinearGradient(
                                      colors: [
                                        const Color(0xFFF7CBCA),
                                        const Color(0xFFB6D7A8),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      stops: [0.3 + _controller.value * 0.4, 1.0],
                                    ).createShader(bounds);
                                  },
                                  child: Text(
                                    'SMART MIRROR',
                                    style: TextStyle(
                                      fontSize: 42,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 10,
                                      height: 0.9,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Votre miroir intelligent',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.white.withOpacity(0.7),
                                    letterSpacing: 3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const Spacer(flex: 1),

                    // Cercle central interactif
                    AnimatedBuilder(
                      animation: _circleAnimation,
                      builder: (context, child) {
                        return GestureDetector(
                          onTap: () {
                            // Animation de tap
                            _controller.forward(from: 0.5);
                          },
                          child: MouseRegion(
                            onEnter: (_) => _onGenderHover(1),
                            onExit: (_) => _onGenderLeave(),
                            child: Transform.scale(
                              scale: 0.8 + _circleAnimation.value * 0.4,
                              child: Container(
                                width: 250,
                                height: 250,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      _selectedGender == 1
                                          ? const Color(0xFFF7CBCA).withOpacity(0.4)
                                          : _selectedGender == 2
                                              ? const Color(0xFFB6D7A8).withOpacity(0.4)
                                              : Colors.white.withOpacity(0.1),
                                      Colors.transparent,
                                    ],
                                    stops: const [0.1, 0.8],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _selectedGender == 1
                                          ? const Color(0xFFF7CBCA).withOpacity(0.3)
                                          : _selectedGender == 2
                                              ? const Color(0xFFB6D7A8).withOpacity(0.3)
                                              : Colors.white.withOpacity(0.1),
                                      blurRadius: 40,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Cercle externe animé
                                    AnimatedContainer(
                                      duration: Duration(milliseconds: 300),
                                      width: 200 + (_selectedGender * 20),
                                      height: 200 + (_selectedGender * 20),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: _selectedGender == 1
                                              ? const Color(0xFFF7CBCA).withOpacity(0.6)
                                              : _selectedGender == 2
                                                  ? const Color(0xFFB6D7A8).withOpacity(0.6)
                                                  : Colors.white.withOpacity(0.3),
                                          width: 2 + (_selectedGender * 0.5),
                                        ),
                                      ),
                                    ),
                                    
                                    // Cercle interne
                                    Container(
                                      width: 150,
                                      height: 150,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          colors: [
                                            const Color(0xFFF7CBCA),
                                            const Color(0xFFB6D7A8),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.account_circle,
                                        size: 70,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    const Spacer(flex: 2),

                    // Instructions
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, (1 - _buttonAnimation.value) * 50),
                          child: Opacity(
                            opacity: _buttonAnimation.value,
                            child: Column(
                              children: [
                                Text(
                                  'Choisissez votre profil',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white.withOpacity(0.9),
                                    letterSpacing: 2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Smart Mirror s\'adapte à votre profil unique',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.white.withOpacity(0.6),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 40),

                    // Boutons innovants
                    AnimatedBuilder(
                      animation: _buttonAnimation,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _buttonAnimation.value,
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildInteractiveButton(
                                  color: const Color(0xFFF7CBCA),
                                  icon: Icons.female,
                                  text: 'PROFIL FEMME',
                                  subtitle: 'Créez votre profil',
                                  isSelected: _selectedGender == 1,
                                  onTap: () {
                                    _animateSelection(1);
                                    Future.delayed(const Duration(milliseconds: 500), () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => FemmeFormScreen(),
                                        ),
                                      );
                                    });
                                  },
                                  onHover: (isHovering) {
                                    _onGenderHover(isHovering ? 1 : 0);
                                  },
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: _buildInteractiveButton(
                                  color: const Color(0xFFB6D7A8),
                                  icon: Icons.male,
                                  text: 'PROFIL HOMME',
                                  subtitle: 'Créez votre profil',
                                  isSelected: _selectedGender == 2,
                                  onTap: () {
                                    _animateSelection(2);
                                    Future.delayed(const Duration(milliseconds: 500), () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => HommeFormScreen(),
                                        ),
                                      );
                                    });
                                  },
                                  onHover: (isHovering) {
                                    _onGenderHover(isHovering ? 2 : 0);
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _animateSelection(int gender) {
    setState(() {
      _selectedGender = gender;
    });
    
    // Animation de sélection
    _controller.forward(from: 0.8);
  }

  Widget _buildInteractiveButton({
    required Color color,
    required IconData icon,
    required String text,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    required Function(bool) onHover,
  }) {
    return MouseRegion(
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isSelected
                  ? [color, color.withOpacity(0.8)]
                  : [color.withOpacity(0.2), color.withOpacity(0.1)],
            ),
            border: Border.all(
              color: isSelected ? color : color.withOpacity(0.3),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 3,
                    ),
                  ]
                : [],
          ),
          child: Stack(
            children: [
              // Effet de brillance
              if (isSelected)
                Positioned(
                  top: -10,
                  right: -10,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [color.withOpacity(0.5), Colors.transparent],
                      ),
                    ),
                  ),
                ),
              
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: isSelected ? 60 : 50,
                      height: isSelected ? 60 : 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            color,
                            color.withOpacity(0.7),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: color.withOpacity(0.5),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ]
                            : [],
                      ),
                      child: Icon(
                        icon,
                        color: const Color(0xFF243B53),
                        size: isSelected ? 28 : 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            text,
                            style: TextStyle(
                              fontSize: isSelected ? 16 : 14,
                              fontWeight: FontWeight.w700,
                              color: isSelected ? Colors.white : color,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                              color: isSelected ? Colors.white.withOpacity(0.9) : color.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: isSelected ? 1 : 0,
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Classe pour les effets de particules
class ParticlePainter extends CustomPainter {
  final double time;
  final Color selectedColor;
  
  ParticlePainter({required this.time, required this.selectedColor});
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = selectedColor.withOpacity(0.1)
      ..style = PaintingStyle.fill;
    
    // Dessiner des particules animées
    for (int i = 0; i < 20; i++) {
      final x = size.width * 0.5 + size.width * 0.3 * sin(time * 0.001 + i * 0.5);
      final y = size.height * 0.5 + size.height * 0.3 * cos(time * 0.001 + i * 0.3);
      final radius = 2 + sin(time * 0.002 + i) * 2;
      
      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint..color = selectedColor.withOpacity(0.05 + sin(time * 0.001 + i) * 0.05),
      );
    }
  }
  
  @override
  bool shouldRepaint(covariant ParticlePainter oldDelegate) {
    return time != oldDelegate.time || selectedColor != oldDelegate.selectedColor;
  }
}