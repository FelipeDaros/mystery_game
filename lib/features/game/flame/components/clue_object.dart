import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class ClueObject extends CircleComponent with TapCallbacks {
  ClueObject({
    required this.clueId,
    required this.isUnlocked,
    required this.onTap,
    required Vector2 position,
  }) : super(
          radius: 28,
          position: position,
          anchor: Anchor.center,
          paint: Paint()
            ..color = isUnlocked
                ? const Color(0x884CAF82)
                : const Color(0xAAC8A96E),
        );

  final String clueId;
  final bool isUnlocked;
  final void Function(String clueId) onTap;

  // anel pulsante
  late final CircleComponent _ring;

  @override
  Future<void> onLoad() async {
    _ring = CircleComponent(
      radius: radius + 6,
      anchor: Anchor.center,
      position: size / 2,
      paint: Paint()
        ..color = const Color(0x44C8A96E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    add(_ring);

    add(TextComponent(
      text: isUnlocked ? '✓' : '?',
      anchor: Anchor.center,
      position: size / 2,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 22,
          color: Color(0xFFFFFFFF),
          fontWeight: FontWeight.bold,
        ),
      ),
    ));
  }

  @override
  void onTapDown(TapDownEvent event) => onTap(clueId);
}
