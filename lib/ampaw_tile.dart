import 'package:flutter/material.dart';

import 'prize.dart';

class AmpawTile extends StatelessWidget {
  const AmpawTile({
    super.key,
    required this.index,
    required this.opened,
    required this.prize,
    required this.onTap,
  });

  final int index;
  final bool opened;
  final Prize? prize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: opened ? null : onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, anim) =>
            ScaleTransition(scale: anim, child: child),
        child: opened
            ? _Opened(key: const ValueKey('open'), prize: prize!)
            : Container(
                key: const ValueKey('closed'),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE0B2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFFFB74D), width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Text('🍘', style: TextStyle(fontSize: 40)),
                    Positioned(
                      bottom: 6,
                      child: Text(
                        '${index + 1}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _Opened extends StatelessWidget {
  const _Opened({super.key, required this.prize});
  final Prize prize;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: prize.isCash ? const Color(0xFFC8E6C9) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: prize.isCash ? const Color(0xFF2E7D32) : Colors.black26,
          width: 2,
        ),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(prize.emoji, style: const TextStyle(fontSize: 26)),
          if (prize.isCash)
            Text(
              prize.title,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 15,
                color: Color(0xFF1B5E20),
              ),
            ),
        ],
      ),
    );
  }
}
