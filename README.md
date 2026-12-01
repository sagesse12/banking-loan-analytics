# 🏦 Banking & Loan Analytics

Analyse d'un portefeuille de prêts : suivi de sa performance et étude du risque de crédit.

**Python · Pandas · PostgreSQL · SQL · Power BI**

> ✅ **Version 1 :** vue globale et analyse du risque. 🚧 Le suivi des remboursements est prévu en version 2.

## 📌 Contexte

Une banque doit suivre ses prêts, détecter les retards et comprendre les facteurs associés aux défauts de paiement. Ce projet transforme des données de prêts en indicateurs faciles à interpréter.

## 📊 Tableaux de bord

### Vue globale
![Vue globale](docs/vue_globale.png)

### Analyse du risque
![Analyse du risque](docs/analyse_risques.png)

## 🔑 Chiffres clés

| Indicateur | Valeur |
|---|---|
| Prêts analysés | 113 035 |
| Montant accordé | 1,70 milliard $ |
| Capital restant dû (encours) | 473,21 millions $ |
| Taux de défaut (prêts terminés) | ≈ 20 % |
| Taux de retard (prêts actifs) | ≈ 2,8 % |

## 💡 Principaux constats

- **Note de crédit :** le taux de défaut augmente à chaque note, de **6,3 % (A)** à **49,6 % (G)**.
- **Durée :** **32,2 %** de défaut sur 60 mois contre **16,1 %** sur 36 mois.
- **Durée par année :** de 2010 à 2018, les prêts sur 60 mois restent au-dessus des prêts sur 36 mois.
- **Motif :** de **30,2 %** (petite entreprise) à **9,7 %** (mariage).

Ces constats sont des **associations**, pas des preuves de cause à effet.

## 🧮 Définitions

| Terme | Définition |
|---|---|
| Défaut | Statut `Default` ou `Charged Off` |
| Retard | Statut `Late` (16 à 120 jours) |
| Prêt terminé | Remboursé ou en défaut |
| Prêt actif | En cours, en délai de grâce ou en retard |
| Taux de défaut | Prêts en défaut / prêts terminés |
| Taux de retard | Prêts en retard / prêts actifs |

## 🗂️ Données et préparation

- Source : [All Lending Club loan data](https://www.kaggle.com/datasets/wordsforthewise/lending-club) (prêts accordés, 2007-2018)
- Échantillon aléatoire de **5 %**, avec graine fixe pour être reproductible
- Statuts regroupés, dates et durées converties
- Demandes conjointes : utilisation du revenu et du taux d'endettement (`dti`) conjoints
- Valeurs de `dti` supérieures à 100 considérées comme manquantes (choix d'analyse)

Les données brutes ne sont pas incluses. Le rapport Power BI contient une copie de l'échantillon.

## 📁 Structure

```
banking-loan-analytics/
├── data/         # Données (non versionnées)
├── notebooks/    # Exploration, nettoyage, chargement
├── sql/          # Schéma et requêtes KPI
├── dashboard/    # Rapport Power BI
└── docs/         # Captures et documentation
```

## 🚀 Reproduire le projet (Windows)

```powershell
git clone https://github.com/sagesse12/banking-loan-analytics.git
cd banking-loan-analytics
py -m venv .venv
.venv\Scripts\python -m pip install pandas ipykernel sqlalchemy "psycopg[binary]"
```

1. Placer `accepted_2007_to_2018Q4.csv` dans `data/`
2. Exécuter `notebooks/01_exploration.ipynb`
3. Créer la base PostgreSQL `banking_loans`, puis exécuter `sql/01_schema.sql`
4. Exécuter `notebooks/02_chargement.ipynb`
5. Ouvrir `dashboard/banking_loans.pbix`

## 🗺️ Feuille de route

- [x] Cadrage du projet
- [x] Exploration et nettoyage
- [x] Base PostgreSQL et requêtes KPI
- [x] Version 1 : vue globale et risque de crédit
- [ ] Version 2 : suivi des remboursements (**données simulées**)
- [ ] Options : profils emprunteurs, Machine Learning

## ⚠️ Limites et éthique

- Outil d'aide à l'analyse : **aucune décision automatique** d'octroi ou de refus de crédit.
- Prêts américains : les conclusions ne se généralisent pas à d'autres marchés.
- Les prêts récents ne sont pas tous terminés : leur taux de défaut est **provisoire**.
- Certains groupes (motifs ou notes rares) contiennent peu de prêts.

## 👤 Auteur

**Sagesse THESSA'A**, élève ingénieur en informatique à 3iL Ingénieurs
[GitHub](https://github.com/sagesse12) · [LinkedIn](https://www.linkedin.com/in/sagesse12)
