# Nouveautés

- **Voir les conflits avant de fusionner.** Mergelio détermine désormais si une fusion produirait des conflits, sans toucher à votre arbre de travail ni à l'index.
  - Dans la barre latérale, une branche locale qui produirait des conflits si elle était fusionnée dans la branche actuelle porte une icône de fusion. Survolez-la pour voir les fichiers en conflit (jusqu'à cinq, puis le nombre restant).
  - Quand votre branche et son upstream ont tous deux avancé, le bouton **Tirer** affiche un avertissement si tirer produirait des conflits. Survolez le bouton pour voir quels fichiers. Il n'y a pas d'avertissement quand tirer ferait un rebase, que vous ayez choisi **Rebase** dans Mergelio ou que `pull.rebase` ou `branch.<nom>.rebase` le demande à git. Un changement de ce réglage s'applique à la prochaine actualisation.
  - Une pull request ouverte en revue indique si elle se fusionne proprement dans sa cible ou quels fichiers seraient en conflit. La vérification est locale, avec les commits que la revue a déjà récupérés.
  - Jusqu'à 50 branches sont vérifiées à la fois, et de nouveau seulement quand une branche bouge. Cela demande git 2.40 ou plus récent. Avec un git plus ancien, rien n'est affiché.
- **Vérifications CI dans les détails du commit.** Sur GitHub et GitLab, les détails d'un commit sélectionné ont maintenant une section **Vérifications** qui liste ses exécutions CI et leurs tâches, avec l'état de chaque tâche et sa durée. Cliquez sur une tâche pour lire son journal dans Mergelio : en couleurs, en direct pendant l'exécution, ou la fin d'un journal très long avec un lien vers le journal complet. Une tâche d'un autre service ouvre sa page dans votre navigateur. GitHub ne montre les journaux qu'à un compte connecté : sans jeton, Mergelio propose d'en connecter un dans **Préférences → Identifiants**. Les tâches sont triées par nom, donc `Tests (2/4)` vient avant `Tests (10/12)`.
- **Relancer la CI depuis Mergelio.** Si **Autoriser les actions sur la forge** est activé et que votre jeton le permet, l'en-tête **Vérifications** propose **Relancer les échecs** quand la CI propre à la forge a échoué, et un journal ouvert propose **Relancer la tâche** une fois la tâche terminée. Aucun des deux ne demande de confirmation, car rien n'est perdu. Après une relance, Mergelio vérifie la CI du commit toutes les quelques secondes pendant une minute, et un journal ouvert suit la nouvelle tentative de la tâche. Tant que les actions sont désactivées, les boutons sont grisés et leur info-bulle explique pourquoi.
- **Badges CI dans le graphe.** Une petite icône à côté du message d'un commit indique si sa CI a réussi, échoué, est en cours ou s'est terminée avec des résultats mitigés. Survolez-la pour lire le résultat en toutes lettres. Les badges viennent de la CI que Mergelio a déjà lue : les commits dont vous avez ouvert les vérifications et les pull requests ouvertes. Avec un jeton, Mergelio lit aussi jusqu'à 20 sommets de branches sur `origin`. Sans jeton, il ne demande rien de plus.
- **La revue d'une pull request liste sa CI comme la section Vérifications**, groupée par exécution, et ses tâches ouvrent aussi leur journal dans Mergelio.
- **Cliquez sur un tag pour trouver son commit.** Un clic sur un tag dans la barre latérale sélectionne dans le graphe le commit qu'il marque, et le tag reste surligné tant que ce commit est sélectionné. Un double-clic extrait le tag en HEAD détachée.

# Modifications

- **Plus rapide avec les grands historiques.** Mesuré sur le dépôt du SDK Flutter, environ 100 000 commits :
  - Faire défiler jusqu'à la page suivante de l'historique ne relit plus toutes les pages précédentes : chaque page prend à peu près le même temps, quelle que soit la profondeur.
  - Le graphe ne lit plus la description complète de chaque commit. Les descriptions se chargent quand vous sélectionnez un commit, et **Modifier le message…** lit la description avant de s'ouvrir. Si le message ne peut pas être lu, la fenêtre le dit au lieu de s'ouvrir avec une description vide. La première page se charge maintenant en environ deux tiers du temps.
  - La lecture de l'historique, des diffs et du blame ne se fait plus dans le fil qui dessine la fenêtre, si bien que les plus gros ne la font plus saccader.
  - Sous macOS et Windows, enregistrer un fichier dans votre éditeur n'actualise que la liste des modifications : une commande git au lieu de plus d'une douzaine. Le focus de la fenêtre, le raccourci d'actualisation, vos propres actions et les commandes du terminal actualisent toujours tout.

# Corrections

- Sur GitHub, un commit avec beaucoup de vérifications les liste désormais toutes, pas seulement la première page.
