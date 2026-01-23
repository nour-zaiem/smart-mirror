import 'package:flutter/material.dart';
import '../utils/constants.dart';

enum CustomButtonType {
  primary,
  secondary,
  outline,
  text,
  success,
  warning,
  error,
}

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final bool isLoading;
  final bool isDisabled;
  final double? width;
  final double? height;
  final Widget? icon;
  final double? iconSize;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final TextStyle? textStyle;
  final Color? customColor;
  final bool fullWidth;

  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.type = CustomButtonType.primary,
    this.isLoading = false,
    this.isDisabled = false,
    this.width,
    this.height,
    this.icon,
    this.iconSize,
    this.padding,
    this.margin,
    this.borderRadius = AppConstants.radiusMD,
    this.textStyle,
    this.customColor,
    this.fullWidth = false,
  }) : super(key: key);

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.shortAnimation,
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
    if (!widget.isDisabled && !widget.isLoading) {
      _animationController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _handleTapCancel() {
    _animationController.reverse();
  }

  bool get _isEnabled => !widget.isDisabled && !widget.isLoading && widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonStyle = _getButtonStyle(theme);

    return Container(
      margin: widget.margin,
      width: widget.fullWidth ? double.infinity : widget.width,
      height: widget.height ?? 48,
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        onTap: _isEnabled ? widget.onPressed : null,
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Opacity(
                opacity: _opacityAnimation.value,
                child: AnimatedContainer(
                  duration: AppConstants.shortAnimation,
                  decoration: BoxDecoration(
                    color: buttonStyle.backgroundColor,
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    border: buttonStyle.border,
                    boxShadow: buttonStyle.boxShadow,
                  ),
                  child: Center(
                    child: widget.isLoading
                        ? _buildLoadingIndicator(buttonStyle)
                        : _buildButtonContent(buttonStyle),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator(ButtonStyle style) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(style.textColor),
      ),
    );
  }

  Widget _buildButtonContent(ButtonStyle style) {
    if (widget.icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            widget.icon,
            size: widget.iconSize ?? 20,
            color: style.textColor,
          ),
          const SizedBox(width: AppConstants.spacingSM),
          Text(
            widget.text,
            style: style.textStyle?.copyWith(color: style.textColor) ??
                TextStyle(
                  color: style.textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      );
    }

    return Text(
      widget.text,
      style: style.textStyle?.copyWith(color: style.textColor) ??
          TextStyle(
            color: style.textColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
    );
  }

  ButtonStyle _getButtonStyle(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;
    final customColor = widget.customColor;

    switch (widget.type) {
      case CustomButtonType.primary:
        return ButtonStyle(
          backgroundColor: _isEnabled
              ? (customColor ?? theme.colorScheme.primary)
              : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
          textColor: _isEnabled ? Colors.white : Colors.grey.shade500,
          border: null,
          boxShadow: _isEnabled
              ? [
                  BoxShadow(
                    color: (customColor ?? theme.colorScheme.primary).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        );

      case CustomButtonType.secondary:
        return ButtonStyle(
          backgroundColor: _isEnabled
              ? theme.colorScheme.secondary
              : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
          textColor: _isEnabled ? Colors.white : Colors.grey.shade500,
          border: null,
          boxShadow: _isEnabled
              ? [
                  BoxShadow(
                    color: theme.colorScheme.secondary.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        );

      case CustomButtonType.outline:
        return ButtonStyle(
          backgroundColor: Colors.transparent,
          textColor: _isEnabled
              ? (customColor ?? theme.colorScheme.primary)
              : Colors.grey.shade400,
          border: Border.all(
            color: _isEnabled
                ? (customColor ?? theme.colorScheme.primary)
                : Colors.grey.shade300,
            width: 2,
          ),
          boxShadow: null,
        );

      case CustomButtonType.text:
        return ButtonStyle(
          backgroundColor: Colors.transparent,
          textColor: _isEnabled
              ? (customColor ?? theme.colorScheme.primary)
              : Colors.grey.shade400,
          border: null,
          boxShadow: null,
        );

      case CustomButtonType.success:
        return ButtonStyle(
          backgroundColor: _isEnabled
              ? AppColors.success
              : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
          textColor: Colors.white,
          border: null,
          boxShadow: _isEnabled
              ? [
                  BoxShadow(
                    color: AppColors.success.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        );

      case CustomButtonType.warning:
        return ButtonStyle(
          backgroundColor: _isEnabled
              ? AppColors.warning
              : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
          textColor: Colors.white,
          border: null,
          boxShadow: _isEnabled
              ? [
                  BoxShadow(
                    color: AppColors.warning.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        );

      case CustomButtonType.error:
        return ButtonStyle(
          backgroundColor: _isEnabled
              ? AppColors.error
              : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
          textColor: Colors.white,
          border: null,
          boxShadow: _isEnabled
              ? [
                  BoxShadow(
                    color: AppColors.error.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        );
    }
  }
}

class ButtonStyle {
  final Color backgroundColor;
  final Color textColor;
  final BoxBorder? border;
  final List<BoxShadow>? boxShadow;
  final TextStyle? textStyle;

  ButtonStyle({
    required this.backgroundColor,
    required this.textColor,
    this.border,
    this.boxShadow,
    this.textStyle,
  });
}
