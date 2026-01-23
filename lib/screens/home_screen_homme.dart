import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'login_screen.dart';
import 'cuisine_page.dart'; // Ajoutez cette ligne

class HomeScreenHomme extends StatefulWidget {
  const HomeScreenHomme({super.key});

  @override
  State<HomeScreenHomme> createState() => _HomeScreenHommeState();
}

class _HomeScreenHommeState extends State<HomeScreenHomme>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutQuint),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onServicePressed(String service, Color color, Widget page) {
    _animationController.animateBack(0.7,
        duration: const Duration(milliseconds: 200));
    
    Future.delayed(const Duration(milliseconds: 200), () {
      _animationController.forward();
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    });
  }

  Widget _buildServiceButton({
    required String title,
    required Widget content,
    required Color color,
    required Widget page,
    required int index,
  }) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final animValue = _animationController.value.clamp(0.0, 1.0);
        
        return Opacity(
          opacity: 1.0, // Toujours complètement visible
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value.dy * 20 * (1 - animValue)), // Réduction de l'effet de translation
            child: Transform.scale(
              scale: 1.0, // Toujours à taille normale
              child: child,
            ),
          ),
        );
      },
      child: SizedBox(
        width: double.infinity,
        height: 120,
        child: ElevatedButton(
          onPressed: () => _onServicePressed(title, color, page),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            padding: EdgeInsets.zero,
            elevation: 8,
            shadowColor: color.withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            side: BorderSide(
              color: color.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color.withOpacity(0.3), // Augmentation de l'opacité
                  color.withOpacity(0.2), // Augmentation de l'opacité
                ],
              ),
            ),
            child: Stack(
              children: [
                // Fond de l'icône/image
                Positioned(
                  left: 15,
                  top: 15,
                  bottom: 15,
                  child: Container(
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: color.withOpacity(0.4), // Augmentation de l'opacité
                      border: Border.all(
                        color: color.withOpacity(0.5), // Augmentation de l'opacité
                        width: 1,
                      ),
                    ),
                    child: Center(child: content),
                  ),
                ),
                
                // Titre et description
                Positioned(
                  left: 120,
                  top: 0,
                  bottom: 0,
                  right: 15,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _getServiceDescription(title),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                // Indicateur
                Positioned(
                  right: 15,
                  bottom: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      children: [
                        Text(
                          'Ouvrir',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward,
                          size: 12,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget pour l'image achat qui remplit tout l'espace (version homme)
  Widget _buildAchatImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/achatH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.lightGreen.withOpacity(0.2), // Vert clair masculin
            child: const Center(
              child: Icon(
                Icons.shopping_bag,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image cuisine (version homme)
  Widget _buildCuisineImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/cuisineH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.orange.withOpacity(0.2),
            child: const Center(
              child: Icon(
                Icons.restaurant,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image sécurité (version homme)
  Widget _buildSecuriteImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/securiteH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.red.withOpacity(0.2),
            child: const Center(
              child: Icon(
                Icons.security,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image armoire (version homme)
  Widget _buildArmoireImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/armoireH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.lightGreen.withOpacity(0.2),
            child: const Center(
              child: Icon(
                Icons.checkroom,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image agenda (version homme)
  Widget _buildAgendaImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/agendaH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.lightGreen.withOpacity(0.2),
            child: const Center(
              child: Icon(
                Icons.calendar_month,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image météo (version homme)
  Widget _buildMeteoImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/meteoH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.green.withOpacity(0.2), // Vert olive
            child: const Center(
              child: Icon(
                Icons.wb_sunny,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image santé (version homme)
  Widget _buildSanteImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/santeH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.lightGreen.withOpacity(0.2),
            child: const Center(
              child: Icon(
                Icons.monitor_heart,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget pour l'image budget (version homme)
  Widget _buildBudgetImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        'assets/images/budgetH.png', // Image masculine
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.lime.withOpacity(0.2), // Vert clair
            child: const Center(
              child: Icon(
                Icons.account_balance_wallet,
                size: 40,
                color: Colors.white,
              ),
            ),
          );
        },
      ),
    );
  }

  // Pages temporaires pour chaque service (couleurs masculines)
  Widget _buildCuisinePage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cuisine AI'),
        backgroundColor: Colors.green, // Vert olive
      ),
      body: const Center(
        child: Text('Page Cuisine - En développement'),
      ),
    );
  }

  Widget _buildSecuritePage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sécurité'),
        backgroundColor: Colors.red, // Rouge
      ),
      body: const Center(
        child: Text('Page Sécurité - En développement'),
      ),
    );
  }

  Widget _buildArmoirePage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Armoire'),
        backgroundColor: Colors.lightGreen, // Vert clair masculin
      ),
      body: const Center(
        child: Text('Page Armoire - En développement'),
      ),
    );
  }

  Widget _buildAchatPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Achat'),
        backgroundColor: const Color(0xFF4CAF50), // Vert clair masculin
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/achatH.png', // Image masculine
              width: 200,
              height: 200,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.shopping_bag,
                  size: 100,
                  color: Colors.blue,
                );
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Module Achat',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Gérez vos listes de courses, suivez vos dépenses et optimisez vos achats.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightGreen, // Vert clair masculin
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text('Retour'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAgendaPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        backgroundColor: Colors.lightGreen, // Vert clair masculin
      ),
      body: const Center(
        child: Text('Page Agenda - En développement'),
      ),
    );
  }

  Widget _buildMeteoPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Météo'),
        backgroundColor: Colors.green, // Vert olive
      ),
      body: const Center(
        child: Text('Page Météo - En développement'),
      ),
    );
  }

  Widget _buildSantePage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Santé'),
        backgroundColor: Colors.lightGreen, // Vert clair masculin
      ),
      body: const Center(
        child: Text('Page Santé - En développement'),
      ),
    );
  }

  Widget _buildBudgetPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget'),
        backgroundColor: Colors.lime, // Vert clair
      ),
      body: const Center(
        child: Text('Page Budget - En développement'),
      ),
    );
  }

  String _getServiceDescription(String title) {
    switch (title) {
      case 'Cuisine AI':
        return 'Recettes intelligentes et gestion des stocks alimentaires';
      case 'Sécurité':
        return 'Surveillance connectée et système d\'alarme intelligent';
      case 'Armoire':
        return 'Gestion de garde-robe et suggestions de tenues';
      case 'Achat':
        return 'Listes de courses et optimisation des dépenses';
      case 'Agenda':
        return 'Calendrier intelligent et gestion des rendez-vous';
      case 'Météo':
        return 'Prévisions personnalisées et recommandations';
      case 'Santé':
        return 'Suivi santé et bien-être personnalisé';
      case 'Budget':
        return 'Gestion budgétaire et suivi des dépenses';
      default:
        return 'Service intelligent';
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final userName = userProvider.firstName.isNotEmpty
        ? userProvider.firstName
        : 'Explorateur';
    final userColor = const Color(0xFF4CAF50); // Vert clair masculin

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150,
            floating: false,
            pinned: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: [
              // Bouton pour sortir
              IconButton(
                icon: const Icon(Icons.logout, color: Colors.white),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                tooltip: 'Déconnexion',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      userColor.withOpacity(0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Center(
                  child: AnimatedBuilder(
                    animation: _scaleAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: child,
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Tableau de Bord',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 1,
                            shadows: [
                              Shadow(
                                color: userColor.withOpacity(0.5),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Bienvenue, $userName',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  // Carte utilisateur
                  AnimatedBuilder(
                    animation: _slideAnimation,
                    builder: (context, child) {
                      return SlideTransition(
                        position: _slideAnimation,
                        child: child,
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.white.withOpacity(0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  userColor.withOpacity(0.8),
                                  userColor.withOpacity(0.2),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.male, // Icône masculine
                                size: 30,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Statistiques',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.6),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    _buildMiniStat('${userProvider.age} ans', Icons.person, Colors.lightGreen),
                                    const SizedBox(width: 15),
                                    _buildMiniStat(userProvider.place, Icons.location_on, Colors.green),
                                    const SizedBox(width: 15),
                                    _buildMiniStat(
                                      'Homme',
                                      Icons.male,
                                      userColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Section services
                  AnimatedBuilder(
                    animation: _fadeAnimation,
                    builder: (context, child) {
                      return FadeTransition(
                        opacity: _fadeAnimation,
                        child: child,
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Services disponibles',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Tous les widgets sont de la même taille',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Liste des services - TOUS DE LA MÊME TAILLE
                  Column(
                    children: [
                      // Cuisine AI
                      _buildServiceButton(
                        title: 'Cuisine AI',
                        content: _buildCuisineImage(),
                        color: Colors.green, // Vert olive
                        page: const CuisinePage(), // Utiliser la vraie page cuisine
                        index: 0,
                      ),

                      const SizedBox(height: 15),

                      // Sécurité
                      _buildServiceButton(
                        title: 'Sécurité',
                        content: _buildSecuriteImage(),
                        color: Colors.green, // Vert olive
                        page: _buildSecuritePage(),
                        index: 1,
                      ),

                      const SizedBox(height: 15),

                      // Armoire
                      _buildServiceButton(
                        title: 'Armoire',
                        content: _buildArmoireImage(),
                        color: Colors.lightGreen, // Vert clair masculin
                        page: _buildArmoirePage(),
                        index: 2,
                      ),

                      const SizedBox(height: 15),

                      // ACHAT - AVEC IMAGE QUI REMPLIT TOUT
                      _buildServiceButton(
                        title: 'Achat',
                        content: _buildAchatImage(),
                        color: const Color(0xFF4CAF50), // Vert clair masculin
                        page: _buildAchatPage(),
                        index: 3,
                      ),

                      const SizedBox(height: 15),

                      // Agenda
                      _buildServiceButton(
                        title: 'Agenda',
                        content: _buildAgendaImage(),
                        color: Colors.lightGreen, // Vert clair masculin
                        page: _buildAgendaPage(),
                        index: 4,
                      ),

                      const SizedBox(height: 15),

                      // Météo
                      _buildServiceButton(
                        title: 'Météo',
                        content: _buildMeteoImage(),
                        color: Colors.green, // Vert olive
                        page: _buildMeteoPage(),
                        index: 5,
                      ),

                      const SizedBox(height: 15),

                      // Santé
                      _buildServiceButton(
                        title: 'Santé',
                        content: _buildSanteImage(),
                        color: Colors.lightGreen, // Vert clair masculin
                        page: _buildSantePage(),
                        index: 6,
                      ),

                      const SizedBox(height: 15),

                      // Budget
                      _buildServiceButton(
                        title: 'Budget',
                        content: _buildBudgetImage(),
                        color: Colors.lime, // Vert clair
                        page: _buildBudgetPage(),
                        index: 7,
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String text, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.2),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            size: 16,
            color: color,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}