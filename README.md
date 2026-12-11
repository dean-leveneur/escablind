# EscaBlind : guidage audio et haptique pour l'escalade

> Projet de terminale (septembre 2023 - juin 2024), équipe de 4 : aider une personne malvoyante à grimper en autonomie sur un mur d'escalade, guidée par la voix et les vibrations.

![Arduino](https://img.shields.io/badge/Arduino-00979D?style=flat-square&logo=arduino&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![BLE](https://img.shields.io/badge/BLE_4.2-0082FC?style=flat-square&logo=bluetooth&logoColor=white)
![Pozyx](https://img.shields.io/badge/UWB_Pozyx-FF6F00?style=flat-square)

## Le système

- **Positionnement 3D ultra-précis** par balises UWB Pozyx : le grimpeur est localisé en continu sur le mur.
- **Transmission BLE** (module HM-10 / BLE 4.2+) entre la carte embarquée et le smartphone.
- **Retour haptique** : un vibreur commandé en PWM, dont l'intensité varie avec la proximité de la prise cible.
- **Application mobile Flutter** : création de parcours (enregistrement de positions successives), sélection de voies, et **guidage vocal en temps réel** (synthèse vocale) annonçant la position relative de la prochaine prise.

![Interface EscaBlind](assets/escablind-interface.png)

## Contenu du dépôt

> Le code source d'origine du projet n'est plus disponible. Le code présent ici est une reconstitution du concept, recréée après le projet pour illustrer l'architecture du système.

```
arduino/
└── escablind_beacon/
    └── escablind_beacon.ino   # Firmware Arduino/ESP32 : lecture Pozyx, BLE, commande PWM du vibreur
flutter/
├── lib/
│   ├── screens/               # Accueil, création de parcours, sélection de voie, guidage
│   ├── services/              # BLE (ble_service.dart), audio / synthèse vocale (audio_service.dart)
│   └── models/                # Données balises, parcours d'escalade
└── pubspec.yaml               # Dépendances : flutter_blue_plus, flutter_tts, provider
```

## Tests

Tests unitaires Flutter dans `flutter/test/` : distance 3D et parsing des trames Pozyx, parsing des messages Arduino (#POS_UWB, #VIB, #STAT, #ERR), sérialisation JSON des prises et comptage des voies. Le firmware Arduino et la connexion BLE ne sont pas couverts (ils demandent du matériel).

```bash
cd flutter
flutter test
```

Les tests sont aussi lancés automatiquement à chaque push (GitHub Actions, `.github/workflows/ci.yml`).

## Résultat

Le prototype d'origine a été testé sur un mur d'escalade : guidage vocal et haptique validé en conditions réelles, avec un grimpeur guidé sans assistance humaine permanente.

## Stack

Arduino / ESP32 · Pozyx UWB · BLE 4.2+ · Vibreur haptique (PWM) · Flutter / Dart · Text-to-Speech

## Contexte

Projet de Sciences de l'Ingénieur (Terminale), mené en équipe de 4.
