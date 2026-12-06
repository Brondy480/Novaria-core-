# Novaria Signal — Base de données

## Responsable
Fidelia — Gestion de la base de données.

## Technologie utilisée
SQLite.

## Objectif
Stocker et gérer les signalements citoyens du service pilote Novaria Signal conformément au contrat API V0.1.

## Structure de la base
La base de données contient une table principale `signalements`.

Elle permet de stocker les références, les catégories, les descriptions, les localisations, les statuts et les dates de création des signalements.

## Règles de gestion
- Référence unique pour chaque signalement.
- Identifiant de demande unique pour empêcher les doublons.
- Catégorie et localisation obligatoires.
- Statut initial : DECLARE.
- Statuts autorisés : DECLARE, VALIDE et REJETE.
- Motif obligatoire en cas de rejet.

## Fichiers
- `schema.sql` : création de la table et des contraintes.
- `seed.sql` : insertion des données fictives.
- `novaria.db` : base SQLite locale, générée à partir des scripts SQL.

## Initialisation
1. Créer une base SQLite nommée `novaria.db`.
2. Exécuter le fichier `schema.sql`.
3. Exécuter le fichier `seed.sql` une seule fois.

## Tests réalisés
- Insertion de signalements.
- Consultation des signalements.
- Modification des statuts.
- Vérification des résultats.

## Intégration
La base sera utilisée par l'API développée avec Node.js et Express.

La génération des références, la gestion des réponses HTTP et le contrôle des transitions de statut seront assurés par l'API.

## Limites
Le modèle proposé contient une seule table adaptée au périmètre minimal du service pilote. Il reste à valider avec l'équipe. L'authentification, les pièces jointes et l'historique complet ne sont pas implémentés dans cette version.