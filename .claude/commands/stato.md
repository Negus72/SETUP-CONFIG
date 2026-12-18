---
description: Aggiorna la sezione "Stato attuale" di CLAUDE.md e la invia subito su GitHub
argument-hint: "[note facoltative da aggiungere]"
---

Aggiorna la sezione **"## Stato attuale"** di `CLAUDE.md` in base a quello che è
stato fatto in questa sessione. Spiega in italiano, passo passo, cosa stai facendo.

1. Leggi `CLAUDE.md` e ripercorri la conversazione e le modifiche ai file di questa
   sessione (`git log` e `git status` aiutano a vedere cosa è cambiato).
2. Riscrivi **solo** la sezione "Stato attuale", mantenendo questo formato:
   - **Ultimo aggiornamento:** data di oggi (AAAA-MM-GG) e nome del PC (`hostname`)
   - **Fatto:** cosa è stato completato (punti brevi)
   - **In corso:** cosa è rimasto a metà, con il file o il punto esatto da cui ripartire
   - **Prossimi passi:** le prossime azioni concrete, in ordine
   Togli le voci ormai superate, non accumulare la storia.
3. Se l'utente ha scritto delle note qui sotto, includile: $ARGUMENTS
4. Invia subito su GitHub, senza aspettare la fine della risposta:
   `git add -A`, `git commit -m "Aggiorna stato attuale (<nome PC>)"`,
   `git pull --rebase`, `git push`. Mai `--force`. In caso di conflitto fermati e
   aiuta l'utente a risolverlo.
5. Mostra all'utente la sezione aggiornata e conferma che è su GitHub.
