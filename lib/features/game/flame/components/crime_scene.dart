import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class CrimeScene extends RectangleComponent {
  CrimeScene({required this.caseId, required Vector2 sceneSize})
      : super(
          size: sceneSize,
          paint: Paint()..color = const Color(0xFF0D2B26),
        );

  final String caseId;

  @override
  Future<void> onLoad() async {
    final elements = switch (caseId) {
      'caso-02' => _studioElements(),
      _ => _officeElements(),
    };
    addAll(elements);
  }

  // Escritório do colecionador (caso-01)
  List<Component> _officeElements() => [
        // chão
        RectangleComponent(
          position: Vector2(0, size.y * 0.65),
          size: Vector2(size.x, size.y * 0.35),
          paint: Paint()..color = const Color(0xFF1A1A0A),
        ),
        // mesa central
        RectangleComponent(
          position: Vector2(size.x * 0.35, size.y * 0.45),
          size: Vector2(size.x * 0.35, size.y * 0.22),
          paint: Paint()..color = const Color(0xFF3D2B1A),
        ),
        // estante à esquerda
        RectangleComponent(
          position: Vector2(0, size.y * 0.05),
          size: Vector2(size.x * 0.18, size.y * 0.6),
          paint: Paint()..color = const Color(0xFF2A1A0D),
        ),
        // janela ao fundo
        RectangleComponent(
          position: Vector2(size.x * 0.55, size.y * 0.05),
          size: Vector2(size.x * 0.22, size.y * 0.3),
          paint: Paint()..color = const Color(0xFF0A1A2A),
        ),
        // cadeira à direita com casaco
        RectangleComponent(
          position: Vector2(size.x * 0.78, size.y * 0.5),
          size: Vector2(size.x * 0.1, size.y * 0.18),
          paint: Paint()..color = const Color(0xFF1A0D0D),
        ),
      ];

  // Estúdio de gravação (caso-02)
  List<Component> _studioElements() => [
        // chão escuro fosco
        RectangleComponent(
          position: Vector2(0, size.y * 0.6),
          size: Vector2(size.x, size.y * 0.4),
          paint: Paint()..color = const Color(0xFF0A0A14),
        ),
        // mesa de controle (mixing board) — centro-baixo
        RectangleComponent(
          position: Vector2(size.x * 0.25, size.y * 0.5),
          size: Vector2(size.x * 0.5, size.y * 0.18),
          paint: Paint()..color = const Color(0xFF1A1A2E),
        ),
        // painel de acesso / recepção — esquerda
        RectangleComponent(
          position: Vector2(0, size.y * 0.2),
          size: Vector2(size.x * 0.15, size.y * 0.45),
          paint: Paint()..color = const Color(0xFF0D0D1A),
        ),
        // câmera de segurança — canto superior direito
        RectangleComponent(
          position: Vector2(size.x * 0.86, size.y * 0.05),
          size: Vector2(size.x * 0.06, size.y * 0.08),
          paint: Paint()..color = const Color(0xFF1A1A1A),
        ),
        // janela para cabine de gravação — ao fundo centro
        RectangleComponent(
          position: Vector2(size.x * 0.35, size.y * 0.05),
          size: Vector2(size.x * 0.3, size.y * 0.28),
          paint: Paint()..color = const Color(0xFF050514),
        ),
        // mesa do escritório — direita
        RectangleComponent(
          position: Vector2(size.x * 0.72, size.y * 0.38),
          size: Vector2(size.x * 0.22, size.y * 0.16),
          paint: Paint()..color = const Color(0xFF1E1E14),
        ),
        // rack de equipamentos — direita fundo
        RectangleComponent(
          position: Vector2(size.x * 0.82, size.y * 0.1),
          size: Vector2(size.x * 0.08, size.y * 0.28),
          paint: Paint()..color = const Color(0xFF141414),
        ),
      ];

  Vector2 get sceneSize => size;
}
