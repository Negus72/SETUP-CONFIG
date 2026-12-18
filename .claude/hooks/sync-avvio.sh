#!/usr/bin/env bash
# Eseguito da Claude Code all'avvio (hook SessionStart).
# 1. Salva in un commit eventuali modifiche rimaste in sospeso su questo PC.
# 2. Scarica le novità da GitHub (git pull --rebase).
# 3. Se questo PC ha commit non ancora inviati, li invia (git push, mai forzato).
# Tutto ciò che stampa viene letto da Claude come contesto iniziale.

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ "${CLAUDE_AUTOSYNC:-1}" = "0" ] && exit 0          # sync disattivata
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] && exit 0      # Claude sul web: non serve
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

export GIT_TERMINAL_PROMPT=0   # mai restare bloccati a chiedere la password
. "$(dirname "$0")/sync-comune.sh"

prendi_lock || { echo "Sync automatica: un'altra sincronizzazione è in corso, salto il pull."; exit 0; }
trap libera_lock EXIT

if operazione_git_in_corso; then
  echo "ATTENZIONE (sync automatica): c'è un merge/rebase di git lasciato a metà. Non ho fatto il pull. Aiuta l'utente a risolverlo (git status) prima di lavorare."
  exit 0
fi

salva_modifiche_locali "Salvataggio automatico all'avvio"

if ! git pull --rebase --quiet >/dev/null 2>&1; then
  if operazione_git_in_corso; then
    git rebase --abort >/dev/null 2>&1
    echo "ATTENZIONE (sync automatica): il pull ha trovato un CONFLITTO tra questo PC e GitHub. Nessun lavoro è andato perso: le modifiche locali sono salvate in commit. Prima di fare altro, proponi all'utente di risolvere il conflitto con 'git pull --rebase' e poi 'git push'."
  else
    echo "Sync automatica: pull non riuscito (rete assente o accesso a GitHub non configurato). Lavori sulla copia locale; verrà riprovato a fine risposta."
  fi
  exit 0
fi

esito_push=""
if ha_commit_da_inviare; then
  if git push --quiet >/dev/null 2>&1; then esito_push=" Inviati a GitHub anche i commit locali in sospeso."
  else esito_push=" Push dei commit locali non riuscito: verrà riprovato."; fi
fi
echo "Sync automatica: repository aggiornato da GitHub ($(git log -1 --format='%h %s')).${esito_push}"
exit 0
