import 'package:flutter_test/flutter_test.dart';

import 'package:escablind/models/beacon_data.dart';
import 'package:escablind/models/climbing_route.dart';

void main() {
  group('PozyxPosition.distanceTo', () {
    test('distance nulle vers le même point', () {
      const position = PozyxPosition(
        x: 120, y: 80, z: 150, timestamp: _dateFixe,
      );
      expect(position.distanceTo(120, 80, 150), 0.0);
    });

    test('distance 3-4-5 dans le plan', () {
      const position = PozyxPosition(
        x: 0, y: 0, z: 0, timestamp: _dateFixe,
      );
      expect(position.distanceTo(3, 4, 0), 5.0);
    });

    test('distance 3D vers l origine', () {
      const position = PozyxPosition(
        x: 120, y: 80, z: 150, timestamp: _dateFixe,
      );
      // racine(120² + 80² + 150²) = racine(43300) = 208.09 environ
      expect(position.distanceTo(0, 0, 0), closeTo(208.09, 0.01));
    });
  });

  group('PozyxPosition.fromSerial', () {
    test('trame valide', () {
      final position = PozyxPosition.fromSerial('#POS_UWB:120,80,150');
      expect(position.x, 120.0);
      expect(position.y, 80.0);
      expect(position.z, 150.0);
    });

    test('texte quelconque donne la position nulle', () {
      final position = PozyxPosition.fromSerial("n'importe quoi");
      expect(position.x, 0.0);
      expect(position.y, 0.0);
      expect(position.z, 0.0);
    });

    test('trame incomplète donne la position nulle', () {
      final position = PozyxPosition.fromSerial('#POS_UWB:120,80');
      expect(position.x, 0.0);
      expect(position.y, 0.0);
      expect(position.z, 0.0);
    });

    test('valeur non numérique remplacée par zéro', () {
      final position = PozyxPosition.fromSerial('#POS_UWB:abc,80,150');
      expect(position.x, 0.0);
      expect(position.y, 80.0);
      expect(position.z, 150.0);
    });
  });

  group('ArduinoMessage.parse', () {
    test('position Pozyx', () {
      final message = ArduinoMessage.parse('#POS_UWB:120,80,150');
      expect(message.type, ArduinoMessageType.pozyxPosition);
      expect(message.value, '120,80,150');
    });

    test('accusé de vibration', () {
      final message = ArduinoMessage.parse('#VIB:128');
      expect(message.type, ArduinoMessageType.vibrationAck);
      expect(message.value, '128');
    });

    test('message de statut', () {
      final message = ArduinoMessage.parse('#STAT:connecté');
      expect(message.type, ArduinoMessageType.status);
      expect(message.value, 'connecté');
    });

    test('message d erreur', () {
      final message = ArduinoMessage.parse('#ERR:E01');
      expect(message.type, ArduinoMessageType.error);
      expect(message.value, 'E01');
    });

    test('message inconnu', () {
      final message = ArduinoMessage.parse('bonjour');
      expect(message.type, ArduinoMessageType.unknown);
      expect(message.value, 'bonjour');
    });

    test('espaces autour de la trame ignorés', () {
      final message = ArduinoMessage.parse('  #VIB:42  ');
      expect(message.type, ArduinoMessageType.vibrationAck);
      expect(message.value, '42');
    });
  });

  group('ClimbingWaypoint', () {
    test('aller-retour JSON', () {
      const prise = ClimbingWaypoint(
        id: 3, name: 'Prise bleue', x: 120, y: 80, z: 150,
      );
      final reconstruite = ClimbingWaypoint.fromJson(prise.toJson());
      expect(reconstruite.id, 3);
      expect(reconstruite.name, 'Prise bleue');
      expect(reconstruite.x, 120.0);
      expect(reconstruite.y, 80.0);
      expect(reconstruite.z, 150.0);
    });
  });

  group('ClimbingRoute', () {
    test('count compte les prises', () {
      const voie = ClimbingRoute(
        id: 'voie-1',
        title: 'Voie facile',
        difficulty: '4a',
        waypoints: [
          ClimbingWaypoint(id: 1, name: 'Départ', x: 0, y: 0, z: 0),
          ClimbingWaypoint(id: 2, name: 'Milieu', x: 50, y: 30, z: 100),
          ClimbingWaypoint(id: 3, name: 'Sommet', x: 100, y: 60, z: 200),
        ],
      );
      expect(voie.count, 3);
    });

    test('count nul pour une voie vide', () {
      const voie = ClimbingRoute(
        id: 'voie-2', title: 'Vide', difficulty: '5a', waypoints: [],
      );
      expect(voie.count, 0);
    });
  });
}

const _dateFixe = DateTime(2026, 1, 1);
