---
description: Sincronizza subito con GitHub (scarica le novità e invia le modifiche)
---

Sincronizza adesso questo PC con GitHub, spiegando in italiano cosa fai:

1. `git status`: se ci sono modifiche, falle vedere all'utente in breve e salvale con
   `git add -A` e `git commit -m "Sync manuale (<nome PC>, <data ora>)"`.
2. `git pull --rebase` per scaricare le novità dagli altri PC.
3. `git push` per inviare i commit locali. Mai `--force`.
4. Se c'è un conflitto, non forzare nulla: spiega quali file sono in conflitto e
   aiuta l'utente a risolverlo, poi completa pull e push.
5. Concludi con una riga: ultimo commit (`git log -1 --oneline`) e stato rispetto a GitHub.
