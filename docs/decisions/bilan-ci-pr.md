# Bilan CI — PR #1

## Incidents et constats

- **Checkout `actions/checkout@v4` :** la capture fournie montre que l’étape de récupération du dépôt a échoué (`git` code de sortie 128) ; les étapes ultérieures sont indiquées comme ignorées. L’explication plus précise — SHA de fusion introuvable — est rapportée, mais n’apparaît pas dans cette capture. La cause exacte n’est donc pas vérifiable avec les éléments disponibles.
- **Checkov :** les contrôles `CKV_AWS_130` (attribution automatique d’une IP publique aux sous-réseaux), `CKV2_AWS_12` (security group par défaut) et `CKV_AWS_8` (chiffrement du volume racine) sont rapportés comme alertes. Aucun rapport Checkov ni journal les montrant n’est fourni : ces constats ne sont pas indépendamment confirmés ici. Les pistes de correction sont de désactiver l’IP publique automatique, restreindre le security group par défaut et chiffrer le volume racine ; elles ne sont pas attestées comme appliquées.
- **Exceptions :** les contrôles 260, 382, 88, 126, 135, ainsi que CKV2 11 et 41, sont rapportés comme autorisés par le professeur. Cette autorisation et les justifications ne sont pas vérifiables avec les éléments disponibles. La fiche 3 exige qu’un écart soit corrigé ou explicitement justifié par une exception documentée dans le code ; une autorisation rapportée ne démontre pas à elle seule cette documentation.
- **État de la PR :** une capture GitHub montre que `main` et `feature/etape-3-ci` sont identiques (« There isn’t anything to compare »). Les pièces disponibles ne démontrent donc ni un diff de PR à intégrer, ni une exécution CI verte. Ne pas présenter le succès de la CI ou une fusion comme vérifiés.

## Point de contrôle avant fusion

La fiche 3 (§3.4) demande un job de synthèse `re-actors/alls-green`, exécuté même après échec (`always()`), dépendant des autres jobs et résumant leurs résultats. C’est ce statut unique qui doit être exigé dans la protection de la branche principale ; il doit bloquer une modification défaillante. Les éléments fournis ne permettent pas de vérifier que ce job existe ni que la règle de protection est effectivement configurée.