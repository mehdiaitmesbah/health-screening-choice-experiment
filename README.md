# Préférences pour trois tests de santé

Expérience de choix discret (DCE) sous Stata. Dans huit scénarios, 43 participants ont chacun choisi entre un test de vue, un test de santé mentale et un dépistage d’IST. Chaque option est décrite par son prix, son délai, son lieu et sa fiabilité annoncée.

## Résultats descriptifs

| Test choisi | Choix | Part des 344 décisions |
|---|---:|---:|
| Santé mentale | 146 | 42,4 % |
| Vue | 131 | 38,1 % |
| Dépistage d’IST | 67 | 19,5 % |

Ces fréquences portent sur les options présentées dans les huit scénarios. Plusieurs décisions proviennent de la même personne.

## Données et reproduction

Le fichier [scenarios.csv](scenarios.csv) contient les 24 options du plan Stata et les effectifs agrégés du questionnaire. La colonne `n` est le nombre de choix. Le script [analyse.do](analyse.do) vérifie la structure et reproduit le tableau. Depuis le dossier du projet, exécuter `do analyse.do` dans Stata.

| Variable | Codage |
|---|---|
| t, alt | Numéro de scénario, position dans le plan |
| test | 1 santé mentale, 2 dépistage d’IST, 3 vue |
| prix | 1 = 10 €, 2 = 20 €, 3 = 40 € |
| delai | 1 immédiat, 2 sous 24 h, 3 sous 3 jours, 4 sous 7 jours |
| modalite | 1 campus, 2 centre médical, 3 pharmacie |
| fiabilite | 1 = 70 %, 2 = 85 %, 3 = 95 % |

## Vérification du codage

Le rapprochement utilise le scénario et le nom du test choisi. L’ordre des trois tests change selon le scénario dans le plan enregistré. Par rapport à ce plan, un codage par position fixe attribue 239 des 344 réponses à une autre option. Les totaux par type de test sont calculés directement à partir des réponses. L’interprétation du rôle du prix, du délai, du lieu et de la fiabilité reste conditionnée à la vérification du formulaire présenté aux participants.

