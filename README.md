# Daily Tracker

Application Flutter de suivi des activités quotidiennes.

## Fonctionnalités

- Cocher les activités du jour
- Progression quotidienne avec pourcentage
- Séries (streaks) par activité
- Statistiques sur 7 jours
- Gestion des activités (ajout, modification, suppression)
- Mode sombre
- Données stockées localement sur l'appareil

## Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.0+)
- Un émulateur Android/iOS ou un appareil connecté

## Installation

Depuis le dossier du projet :

```bash
flutter create . --project-name daily_tracker
flutter pub get
```

> La commande `flutter create .` génère les dossiers plateforme (`android/`, `ios/`, etc.) sans écraser le code dans `lib/`.

## Lancer l'application

```bash
flutter run
```

Pour Windows desktop :

```bash
flutter run -d windows
```

## Structure du projet

```
lib/
├── main.dart              # Point d'entrée
├── app.dart               # MaterialApp et thème
├── models/                # Activity, DailyLog
├── providers/             # État global (Provider)
├── services/              # Persistance SharedPreferences
├── screens/               # Accueil, Stats, Activités, Réglages
├── widgets/               # Composants réutilisables
├── utils/                 # Dates, streaks, icônes
└── theme/                 # Thème clair / sombre
```

## Prochaines étapes possibles

- Notifications de rappel
- Compteurs (ex. verres d'eau)
- Widget écran d'accueil
- Export des données
