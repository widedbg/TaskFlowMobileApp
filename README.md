# TaskFlow

Mini-projet Flutter de gestion intelligente de taches avec architecture MVVM, Hive et Provider.

## Fonctionnalites

- Authentification simplifiee (login local persistant via Hive)
- Gestion des taches (CRUD complet)
- Gestion des projets (CRUD complet)
- Collaboration (assignation des taches aux utilisateurs)
- Suivi d avancement (statuts + progression par projet)
- Interface moderne Material 3
- Persistance locale des donnees avec Hive
- Gestion d etat avec Provider

## Comptes de demonstration

- `admin@gmail.com` / `123456`
- `user@gmail.com` / `123456`


## Stack technique

- Flutter + Dart
- Hive / hive_flutter
- Provider (state management)
- MVVM (models / services /  providers (viewmodels)/ views)

## Structure

```text
lib/
├── main.dart
├── core/
│   ├── theme/app_theme.dart
│   └── utils/{constants.dart}
├── models/
├── services/
├── viewmodels/
├── providers/
├── views/
│   ├── auth/
│   ├── home/
│   ├── tasks/
│   ├── projects/
│   └── profile/
├── widgets/
└── routes/
```

## Lancer le projet

1. Installer les dependances

```bash
flutter pub get
```

2. Executer l application

```bash
flutter run
```

## Captures d’écran
- `screenshots/login.png` : Demo login 
- `screenshots/home.png` : écran d’accueil avec accès aux projets et au profil
- `screenshots/projects.png` : liste des projets et bouton de création de projet
- `screenshots/tasks.png` : vue des tâches en colonnes To Do / Doing / Done
- `screenshots/task_detail.png` : détail d’une tâche avec changement de statut et suppression
- `screenshots/profile.png` : écran profil avec mode sombre et bouton logout