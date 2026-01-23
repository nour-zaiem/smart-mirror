import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ThemeToggle extends StatefulWidget {
  final String currentGender;
  final Function(String) onGenderChanged;
  final bool showLabels;
  final double size;

  const ThemeToggle({
    Key? key,
    required this.currentGender,
    required this.onGenderChanged,
    this.showLabels = true,
    this.size = 60.0,
  }) : super(key: key);

  @override
  State<ThemeToggle> createState() => _ThemeToggleState();
}

class _ThemeToggleState extends State<ThemeToggle> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.mediumAnimation,
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: widget.currentGender == AppConstants.genderMale ? 0.0 : 1.0,
      end: widget.currentGender == AppConstants.genderMale ? 0.0 : 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void didUpdateWidget(ThemeToggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentGender != widget.currentGender) {
      _slideAnimation = Tween<double>(
        begin: _slideAnimation.value,
        end: widget.currentGender == AppConstants.genderMale ? 0.0 : 1.0,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ));
      _animationController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleGender() {
    final newGender = widget.currentGender == AppConstants.genderMale
        ? AppConstants.genderFemale
        : AppConstants.genderMale;
    
    widget.onGenderChanged(newGender);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMale = widget.currentGender == AppConstants.genderMale;

    return GestureDetector(
      onTap: _toggleGender,
      child: Container(
        width: widget.size * 2,
        height: widget.size,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(widget.size / 2),
          border: Border.all(
            color: theme.colorScheme.outline.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background gradient
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.size / 2),
                gradient: LinearGradient(
                  colors: [
                    AppColors.malePrimary.withOpacity(0.1),
                    AppColors.femalePrimary.withOpacity(0.1),
                  ],
                ),
              ),
            ),
            
            // Sliding indicator
            AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) {
                return Positioned(
                  left: _slideAnimation.value * widget.size,
                  top: 0,
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isMale
                            ? [AppColors.malePrimary, AppColors.maleSecondary]
                            : [AppColors.femalePrimary, AppColors.femaleSecondary],
                      ),
                      borderRadius: BorderRadius.circular(widget.size / 2),
                      boxShadow: [
                        BoxShadow(
                          color: (isMale ? AppColors.malePrimary : AppColors.femalePrimary)
                              .withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            // Icons and labels
            Row(
              children: [
                // Male option
                Expanded(
                  child: Center(
                    child: widget.showLabels
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.male,
                                color: isMale ? Colors.white : AppColors.malePrimary.withOpacity(0.6),
                                size: widget.size * 0.4,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Homme',
                                style: TextStyle(
                                  color: isMale ? Colors.white : AppColors.malePrimary.withOpacity(0.6),
                                  fontSize: widget.size * 0.15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )
                        : Icon(
                            Icons.male,
                            color: isMale ? Colors.white : AppColors.malePrimary.withOpacity(0.6),
                            size: widget.size * 0.5,
                          ),
                  ),
                ),
                
                // Female option
                Expanded(
                  child: Center(
                    child: widget.showLabels
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.female,
                                color: !isMale ? Colors.white : AppColors.femalePrimary.withOpacity(0.6),
                                size: widget.size * 0.4,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Femme',
                                style: TextStyle(
                                  color: !isMale ? Colors.white : AppColors.femalePrimary.withOpacity(0.6),
                                  fontSize: widget.size * 0.15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )
                        : Icon(
                            Icons.female,
                            color: !isMale ? Colors.white : AppColors.femalePrimary.withOpacity(0.6),
                            size: widget.size * 0.5,
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ThemeSelector extends StatelessWidget {
  final String currentGender;
  final Function(String) onGenderChanged;

  const ThemeSelector({
    Key? key,
    required this.currentGender,
    required this.onGenderChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingLG),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Thème',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppConstants.spacingMD),
          Text(
            'Choisissez votre thème préféré',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: AppConstants.spacingLG),
          
          // Theme options
          Row(
            children: [
              Expanded(
                child: _buildThemeOption(
                  context,
                  title: 'Homme',
                  icon: Icons.male,
                  color: AppColors.malePrimary,
                  isSelected: currentGender == AppConstants.genderMale,
                  onTap: () => onGenderChanged(AppConstants.genderMale),
                ),
              ),
              const SizedBox(width: AppConstants.spacingMD),
              Expanded(
                child: _buildThemeOption(
                  context,
                  title: 'Femme',
                  icon: Icons.female,
                  color: AppColors.femalePrimary,
                  isSelected: currentGender == AppConstants.genderFemale,
                  onTap: () => onGenderChanged(AppConstants.genderFemale),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacingMD),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusMD),
          border: Border.all(
            color: isSelected ? color : Theme.of(context).colorScheme.outline.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? color : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              size: 32,
            ),
            const SizedBox(height: AppConstants.spacingSM),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? color : Theme.of(context).colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
