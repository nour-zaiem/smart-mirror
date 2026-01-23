import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../utils/constants.dart';

class ChatBubble extends StatefulWidget {
  final ChatMessage message;
  final bool showTimestamp;
  final VoidCallback? onLongPress;

  const ChatBubble({
    Key? key,
    required this.message,
    this.showTimestamp = true,
    this.onLongPress,
  }) : super(key: key);

  @override
  State<ChatBubble> createState() => _ChatBubbleState();
}

class _ChatBubbleState extends State<ChatBubble> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.shortAnimation,
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: widget.message.isUserMessage ? 50.0 : -50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isUser = widget.message.isUserMessage;
    
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_slideAnimation.value, 0),
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingMD,
                vertical: AppConstants.spacingXS,
              ),
              child: Column(
                crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  // Bulle de message
                  GestureDetector(
                    onLongPress: widget.onLongPress,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.75,
                      ),
                      padding: const EdgeInsets.all(AppConstants.spacingMD),
                      decoration: BoxDecoration(
                        color: isUser
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(AppConstants.radiusLG),
                          topRight: const Radius.circular(AppConstants.radiusLG),
                          bottomLeft: isUser 
                              ? const Radius.circular(AppConstants.radiusLG)
                              : const Radius.circular(AppConstants.radiusSM),
                          bottomRight: isUser
                              ? const Radius.circular(AppConstants.radiusSM)
                              : const Radius.circular(AppConstants.radiusLG),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Message texte
                          Text(
                            isUser ? widget.message.message : widget.message.response,
                            style: TextStyle(
                              color: isUser
                                  ? Colors.white
                                  : Theme.of(context).colorScheme.onSurface,
                              fontSize: 16,
                            ),
                          ),
                          
                          // Timestamp
                          if (widget.showTimestamp) ...[
                            const SizedBox(height: AppConstants.spacingXS),
                            Text(
                              _formatTimestamp(widget.message.timestamp),
                              style: TextStyle(
                                color: isUser
                                    ? Colors.white.withOpacity(0.7)
                                    : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  
                  // Icône de statut
                  if (isUser) ...[
                    const SizedBox(height: AppConstants.spacingXS),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.done_all,
                          size: 16,
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
                        ),
                        const SizedBox(width: AppConstants.spacingXS),
                        Text(
                          'Lu',
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours} h';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} j';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}

class ChatInputField extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback? onSend;
  final String? hintText;
  final bool enabled;

  const ChatInputField({
    Key? key,
    required this.controller,
    this.onSend,
    this.hintText,
    this.enabled = true,
  }) : super(key: key);

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  bool _isEmpty = true;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    final isEmpty = widget.controller.text.trim().isEmpty;
    if (_isEmpty != isEmpty) {
      setState(() {
        _isEmpty = isEmpty;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMD),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Champ de texte
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.background,
                  borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                  ),
                ),
                child: TextField(
                  controller: widget.controller,
                  enabled: widget.enabled,
                  maxLines: null,
                  textInputAction: TextInputAction.send,
                  decoration: InputDecoration(
                    hintText: widget.hintText ?? 'Tapez votre message...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacingMD,
                      vertical: AppConstants.spacingMD,
                    ),
                  ),
                  onSubmitted: (value) {
                    if (!_isEmpty && widget.enabled) {
                      widget.onSend?.call();
                    }
                  },
                ),
              ),
            ),
            
            const SizedBox(width: AppConstants.spacingSM),
            
            // Bouton d'envoi
            AnimatedContainer(
              duration: AppConstants.shortAnimation,
              decoration: BoxDecoration(
                color: _isEmpty && widget.enabled
                    ? Theme.of(context).colorScheme.outline.withOpacity(0.3)
                    : Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: (_isEmpty || !widget.enabled) ? null : widget.onSend,
                icon: Icon(
                  Icons.send,
                  color: (_isEmpty || !widget.enabled)
                      ? Theme.of(context).colorScheme.onSurface.withOpacity(0.4)
                      : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
