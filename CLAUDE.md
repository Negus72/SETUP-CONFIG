# CLAUDE.md

Questo file viene letto da Claude all'inizio di ogni sessione, su qualsiasi PC.
Tienilo aggiornato: è la "memoria condivisa" del progetto.

## Obiettivo del progetto
- Procedure di installazione, script e configurazioni delle postazioni di lavoro.
<!-- Completa in 2-3 righe cosa stai costruendo e perché. -->

## Regole per Claude
- Rispondi sempre in italiano.
- Ragiona passo passo e spiega cosa stai facendo.
- Pull, commit e push sono automatici (hook in `.claude/settings.json`). Se all'avvio
  ricevi un avviso di CONFLITTO o di sync non riuscita, segnalalo subito all'utente
  e aiutalo a risolverlo prima di fare altro.
- A fine lavoro: aggiorna la sezione "Stato attuale" qui sotto (comando `/stato`).
- Non usare mai `git push --force`.
- Il repository è PUBBLICO: mai salvare qui password, token, chiavi di licenza o
  dati dei clienti. Annota solo dove si trovano (es. gestore password, OneDrive).

## Convenzioni
- Messaggi di commit brevi e in italiano, al presente (es. "Aggiunge procedura installazione Git").
- Un commit per ogni passo logico concluso.

## Struttura del repository
- `CLAUDE.md` — questo file (obiettivi, regole, stato).
- `GUIDA-SYNC.md` — come lavorare su più PC senza perdere progressi.
- `.claude/settings.json` e `.claude/hooks/` — sincronizzazione automatica con GitHub.
- `.claude/commands/` — comandi `/stato` (aggiorna lo Stato attuale e lo invia) e `/sync` (sincronizza subito).
- `NUOVA-POSTAZIONE.md` — come preparare un nuovo PC.
- `mods/pulsanti-sync/` — pulsanti Stato e Sync per Claude.
- `README.md` — presentazione breve.

## Stato attuale
- **Ultimo aggiornamento:** 2026-12-18 (06566-01)
- **Fatto:** creato il repository con sincronizzazione automatica e comandi /stato e /sync.
- **In corso:** —
- **Prossimi passi:** completare la sezione "Obiettivo del progetto".
