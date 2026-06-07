import 'package:flame/camera.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:mystery_shared/mystery_shared.dart';

import 'components/clue_object.dart';
import 'components/crime_scene.dart';

typedef _Pos = ({double x, double y});

// Hotspot positions per case (virtual canvas 1600×900).
// Only clues with a physical location in the scene have entries here.
// Testimonial clues (locationId == null) are unlocked via interrogation, not tapped.
const _positions = <String, Map<String, _Pos>>{
  'caso-01': {
    'pista-01': (x: 870.0, y: 520.0), // copo de vinho — mesa central
    'pista-02': (x: 260.0, y: 340.0), // testamento — escrivaninha
    'pista-03': (x: 1310.0, y: 570.0), // recibo — casaco na cadeira
    'pista-04': (x: 440.0, y: 490.0), // chave — gaveta
    'pista-06': (x: 720.0, y: 680.0), // celular — mesa lateral
    'pista-07': (x: 100.0, y: 230.0), // agenda — estante
  },
  'caso-02': {
    'pista-01': (x: 450.0, y: 580.0), // frasco midazolam — lixeira banheiro
    'pista-02': (x: 180.0, y: 310.0), // log de acesso — painel da recepção
    'pista-03': (x: 1020.0, y: 420.0), // extrato bancário — mesa do escritório
    'pista-04': (x: 1380.0, y: 160.0), // câmera de segurança — canto superior
    'pista-07': (x: 730.0, y: 610.0), // celular da vítima — mesa de controle
  },
};

class MysteryGame extends FlameGame with ScaleDetector, DragCallbacks {
  MysteryGame({
    required this.caseId,
    required this.clues,
    required this.unlockedClueIds,
    required this.onClueTapped,
  });

  final String caseId;
  final List<Clue> clues;
  final List<String> unlockedClueIds;
  final void Function(String clueId) onClueTapped;

  static const _sceneWidth = 1600.0;
  static const _sceneHeight = 900.0;

  double _zoom = 1.0;

  @override
  Future<void> onLoad() async {
    camera = CameraComponent.withFixedResolution(
      width: _sceneWidth,
      height: _sceneHeight,
    );

    final casePositions = _positions[caseId] ?? {};
    final scene = CrimeScene(
      caseId: caseId,
      sceneSize: Vector2(_sceneWidth, _sceneHeight),
    );
    world.add(scene);

    // Adiciona hotspots apenas para pistas com posição física na cena
    for (final clue in clues) {
      final pos = casePositions[clue.id];
      if (pos == null) continue;

      world.add(ClueObject(
        clueId: clue.id,
        isUnlocked: unlockedClueIds.contains(clue.id),
        onTap: onClueTapped,
        position: Vector2(pos.x, pos.y),
      ));
    }
  }

  @override
  void onScaleUpdate(ScaleUpdateInfo info) {
    _zoom = (_zoom * info.scale.global.x).clamp(0.8, 3.0);
    camera.viewfinder.zoom = _zoom;
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    camera.viewfinder.position -= event.localDelta / _zoom;
  }
}
