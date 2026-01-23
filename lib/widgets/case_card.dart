import 'package:flutter/material.dart';
import '../models/case_item.dart';
import '../utils/constants.dart';

class CaseCard extends StatefulWidget {
  final CaseItem caseItem;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool isSelected;
  final bool showFavorite;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;
  final double? width;
  final double? height;

  const CaseCard({
    Key? key,
    required this.caseItem,
    this.onTap,
    this.onLongPress,
    this.isSelected = false,
    this.showFavorite = false,
    this.isFavorite = false,
    this.onFavoriteToggle,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  State<CaseCard> createState() => _CaseCardState();
}

class _CaseCardState extends State<CaseCard> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.mediumAnimation,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _opacityAnimation = Tween<double>(
      begin: 1.0,
      end: 0.7,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
    widget.onTap?.call();
  }

  void _handleTapCancel() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onLongPress: widget.onLongPress,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _opacityAnimation.value,
              child: Container(
                width: widget.width,
                height: widget.height,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      widget.caseItem.color.withOpacity(0.8),
                      widget.caseItem.color.withOpacity(0.6),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.caseItem.color.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                    if (widget.isSelected)
                      BoxShadow(
                        color: widget.caseItem.color,
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                  ],
                  border: widget.isSelected
                      ? Border.all(
                          color: widget.caseItem.color,
                          width: 3,
                        )
                      : null,
                ),
                child: Stack(
                  children: [
                    // Contenu principal
                    Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingMD),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Icône et bouton favori
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Icône
                              Container(
                                padding: const EdgeInsets.all(AppConstants.spacingSM),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(AppConstants.radiusMD),
                                ),
                                child: Icon(
                                  _getIconData(widget.caseItem.icon),
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              
                              // Bouton favori
                              if (widget.showFavorite)
                                GestureDetector(
                                  onTap: widget.onFavoriteToggle,
                                  child: Container(
                                    padding: const EdgeInsets.all(AppConstants.spacingXS),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(AppConstants.radiusMD),
                                    ),
                                    child: Icon(
                                      widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                                      color: widget.isFavorite ? Colors.red : Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          
                          const Spacer(),
                          
                          // Titre
                          Text(
                            widget.caseItem.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          
                          const SizedBox(height: AppConstants.spacingXS),
                          
                          // Description
                          Text(
                            widget.caseItem.description,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          
                          const SizedBox(height: AppConstants.spacingSM),
                          
                          // Tags
                          if (widget.caseItem.tags.isNotEmpty) ...[
                            Wrap(
                              spacing: AppConstants.spacingXS,
                              runSpacing: AppConstants.spacingXS,
                              children: widget.caseItem.tags.take(3).map((tag) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppConstants.spacingXS,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                                  ),
                                  child: Text(
                                    tag,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ],
                      ),
                    ),
                    
                    // Indicateur de sélection
                    if (widget.isSelected)
                      Positioned(
                        top: AppConstants.spacingSM,
                        right: AppConstants.spacingSM,
                        child: Container(
                          padding: const EdgeInsets.all(AppConstants.spacingXS),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppConstants.radiusMD),
                          ),
                          child: Icon(
                            Icons.check_circle,
                            color: widget.caseItem.color,
                            size: 20,
                          ),
                        ),
                      ),
                    
                    // Indicateur inactif
                    if (!widget.caseItem.isActive)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.block,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'kitchen':
        return Icons.kitchen;
      case 'account_balance_wallet':
        return Icons.account_balance_wallet;
      case 'bed':
        return Icons.bed;
      case 'bathtub':
        return Icons.bathtub;
      case 'weekend':
        return Icons.weekend;
      case 'work':
        return Icons.work;
      case 'garage':
        return Icons.garage;
      case 'yard':
        return Icons.yard;
      default:
        return Icons.apps;
    }
  }
}
