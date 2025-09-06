# Documentation de l'application AppNote

## Structure du projet
- `lib/` : Contient le code source principal (écrans, modèles, base de données)
- `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` : Dossiers de plateformes Flutter
- `pubspec.yaml` : Dépendances et configuration du projet

## Fonctionnalités principales
- Authentification sécurisée (connexion par email ou mot de passe)
- Liste des notes avec organisation claire
- Ajout, édition, suppression de notes
- Marquage des notes comme "très importantes"
- Stockage local avec SQLite
- Affichage de la date et l'heure d'ajout/sauvegarde

## Structure des données
```dart
class Note {
  int? id;
  String title;
  String content;
  DateTime date;
  bool important;
}
```

## Navigation
- `LoginScreen` → `NotesScreen` → `EditNoteScreen`

## Ergonomie
- Palette de couleurs agréable
- Polices lisibles
- Boutons et interactions bien visibles
- Messages d’erreur explicites

## Installation
1. Installer Flutter
2. Cloner le projet
3. Lancer `flutter pub get`
4. Exécuter `flutter run`

## Utilisation
- Se connecter avec email ou mot de passe
- Ajouter/éditer une note
- Marquer comme importante si besoin
- Les notes importantes sont accessibles dans la liste

## Choix de conception
- Utilisation de `provider` pour la gestion d’état
- Base SQLite pour la persistance locale
- Interface simple et intuitive

## Wireframing
Voir le dossier `wireframes/` pour les schémas et images

---

# API HTTP (exemple pour extension future)

```
GET /notes            # Récupérer toutes les notes
POST /notes           # Ajouter une nouvelle note
PUT /notes/{id}       # Modifier une note
DELETE /notes/{id}    # Supprimer une note
```

Corps d'une note :
```json
{
  "id": 1,
  "title": "Titre",
  "content": "Contenu de la note",
  "date": "2025-09-01T12:34:56",
  "important": true
}
```
