# 🏦 Banking & Loan Analytics

Analyse d'un portefeuille de prêts : suivi de sa performance et étude du risque de crédit.

> 🚧 **Projet en cours** : démarré en novembre 2026.

## 📌 Contexte

Une banque qui accorde des prêts doit suivre son portefeuille, contrôler les remboursements, détecter les retards et comprendre les facteurs associés aux défauts de paiement. Ce projet vise à transformer des données de prêts en indicateurs fiables et faciles à interpréter.

## 🎯 Objectifs

- Mesurer le volume et le montant des prêts accordés
- Suivre les remboursements et les soldes restant dus
- Identifier les prêts en retard ou en défaut
- Calculer les taux de remboursement et de défaut
- Comparer les risques selon les caractéristiques des prêts
- Construire des tableaux de bord interactifs

## 👥 Utilisateurs visés

| Utilisateur | Besoin principal |
|---|---|
| Responsable des crédits | Suivre les prêts accordés et leur évolution |
| Analyste crédit | Étudier les risques de défaut |
| Gestionnaire de prêts | Suivre les remboursements et les retards |
| Direction financière | Consulter la performance globale |
| Responsable des risques | Identifier les catégories les plus risquées |

## 🧩 Modules

| Module | Contenu | État |
|---|---|---|
| Vue du portefeuille | Volumes, montants, encours, statuts, évolution | À faire |
| Risque de crédit | Défauts selon le motif, le montant, la durée, le revenu | À faire |
| Suivi des remboursements | Échéances, retards, impayés (**données simulées**) | À faire |
| Profils emprunteurs | Analyse complémentaire | Optionnel |
| Modèle prédictif | Estimation du risque avec Scikit-learn | Optionnel |

## 🗂️ Données

Jeu public [All Lending Club loan data](https://www.kaggle.com/datasets/wordsforthewise/lending-club) (prêts accordés, 2007-2018), publié sur Kaggle.

Les données ne sont pas incluses dans ce dépôt en raison de leur taille.

## 🛠️ Technologies prévues

Python · Pandas · PostgreSQL · SQL · Power BI · Git

## 📁 Structure du projet

```
banking-loan-analytics/
├── data/         # Données brutes (non versionnées)
├── notebooks/    # Exploration et nettoyage
├── sql/          # Schéma et requêtes
├── dashboard/    # Rapport Power BI
└── docs/         # Cahier des charges et documentation
```

## 🚀 Installation (Windows)

```powershell
git clone https://github.com/sagesse12/banking-loan-analytics.git
cd banking-loan-analytics
py -m venv .venv
.venv\Scripts\python -m pip install pandas ipykernel
```

Télécharger ensuite le jeu de données et placer `accepted_2007_to_2018Q4.csv` dans `data/`.

## 🗺️ Feuille de route

- [x] Cadrage du projet
- [x] Exploration et nettoyage des données
- [x] Base PostgreSQL et requêtes des KPI
- [ ] Version 1 : vue du portefeuille et risque de crédit
- [ ] Version 2 : suivi des remboursements
- [ ] Options : profils emprunteurs, Machine Learning

## ⚠️ Limites et éthique

- Outil d'aide à l'analyse : **aucune décision automatique** d'octroi ou de refus de crédit.
- Les données concernent des prêts aux États-Unis : les conclusions ne se généralisent pas à d'autres marchés.
- Les prêts récents n'ont pas encore eu le temps de faire défaut, ce qui peut fausser les comparaisons.
- Les échéances et paiements simulés ne servent pas à tirer des conclusions sur le risque.

## 👤 Auteur

**Sagesse THESSA'A**, élève ingénieur en informatique à 3iL Ingénieurs
[GitHub](https://github.com/sagesse12) · [LinkedIn](https://www.linkedin.com/in/sagesse12)
