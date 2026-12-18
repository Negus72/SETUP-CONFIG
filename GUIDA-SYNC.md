# Lavorare su più PC senza perdere progressi

L'idea è semplice: **GitHub è l'unica fonte di verità**. Ogni PC scarica
l'ultima versione all'inizio e la ricarica alla fine. Da questa versione
**lo fa Claude in automatico**: tu devi solo preparare ogni PC una volta.

## 1. Preparazione (una volta sola per ogni PC)

1. Installa Git: https://git-scm.com/downloads
   (su Windows include "Git Bash", che serve agli script automatici).
2. Configura nome ed email (gli stessi su tutti i PC):
   ```
   git config --global user.name "Il tuo nome"
   git config --global user.email "la-tua-email"
   ```
3. Accedi a GitHub. Il modo più semplice è GitHub CLI (https://cli.github.com):
   ```
   gh auth login
   ```
   Quando chiede di autenticare Git con le tue credenziali, rispondi **Yes**:
   così pull e push funzionano senza chiedere la password.
4. Scarica il repository in una cartella a tua scelta:
   ```
   git clone https://github.com/Negus72/Setup-e-configurazioni.git
   cd Setup-e-configurazioni
   ```
5. Avvia Claude **dentro quella cartella** (`claude`). La prima volta ti
   chiederà se ti fidi della cartella: rispondi di sì, altrimenti gli
   automatismi non partono.

Il passo 4 è l'unico che non si può automatizzare: finché il repository
non è sul PC, Claude non ha niente da sincronizzare.

## 2. Cosa succede in automatico

Gli automatismi sono in `.claude/settings.json` (gli "hook" di Claude Code)
e negli script di `.claude/hooks/`. Viaggiano con il repository, quindi
valgono su tutti i PC appena fai il clone.

| Quando | Cosa fa |
| --- | --- |
| **Avvio di Claude** (anche `--resume`) | Salva in un commit le eventuali modifiche rimaste in sospeso, esegue `git pull --rebase` e invia i commit locali non ancora inviati. Claude riceve un breve resoconto. |
| **Fine di ogni risposta di Claude** | Se ci sono file cambiati: commit automatico, poi `git push`. Se GitHub ha novità dall'altro PC, prima le integra. Gira in background, non ti rallenta. |
| **Chiusura di Claude** | Ultimo controllo uguale al precedente, staccato in background (Claude concede pochissimo tempo alla chiusura). |

Regole di sicurezza degli script:
- **Mai push forzati**: il lavoro su GitHub non viene mai sovrascritto.
- **In caso di conflitto non toccano nulla**: le tue modifiche restano in
  un commit sul PC e, al successivo avvio, Claude ti avvisa e ti aiuta.
- **Senza rete** lavori normalmente: la sincronizzazione riprova da sola
  alla risposta successiva o al prossimo avvio.
- Su Claude sul web (claude.ai/code) gli script non fanno nulla: lì le
  modifiche passano dalle pull request.

I commit automatici si chiamano "Sync automatico (nome-PC, data ora)".
Se vuoi un commit con un nome tuo, chiedilo a Claude prima di chiudere.

### Disattivare la sincronizzazione per una sessione
Avvia Claude con la variabile `CLAUDE_AUTOSYNC=0`:
- macOS/Linux: `CLAUDE_AUTOSYNC=0 claude`
- Windows (PowerShell): `$env:CLAUDE_AUTOSYNC=0; claude`

### File che non vengono sincronizzati
Quelli elencati in `.gitignore` (per esempio `.env` e
`.claude/settings.local.json`). Aggiungi lì tutto ciò che è personale del
singolo PC o contiene password.

## 3. A fine lavoro

Scrivi `/stato`: Claude aggiorna la sezione "Stato attuale" di `CLAUDE.md`
e la invia subito su GitHub (puoi aggiungere note: `/stato finito il capitolo 2`).
Per sincronizzare a mano in qualsiasi momento c'è `/sync`.
Il salvataggio su GitHub avviene da solo.

## 4. Se qualcosa va storto

- **Claude all'avvio segnala un CONFLITTO**: lo stesso file è stato
  modificato su due PC. Chiedi a Claude: "risolvi il conflitto di git e
  fai push".
- **Claude segnala "pull non riuscito"**: manca la rete o l'accesso a
  GitHub. Controlla la connessione e ripeti `gh auth login`.
- **Hai lavorato su un PC senza chiudere Claude e il PC si è spento**:
  le modifiche fatte fino all'ultima risposta sono già su GitHub; il resto
  verrà inviato al prossimo avvio di Claude su quel PC.
- **Vuoi farlo a mano**: i comandi restano quelli di sempre,
  `git pull` all'inizio e `git add -A`, `git commit -m "..."`, `git push`
  alla fine.

## 5. Claude sul web (claude.ai/code)

Se usi Claude dal browser, collega il repository al progetto: Claude
lavorerà direttamente su GitHub e proporrà le modifiche come pull request.
Dopo averle unite (merge), i PC le riceveranno al prossimo avvio di Claude.
