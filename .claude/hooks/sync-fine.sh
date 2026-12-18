#!/usr/bin/env bash
# Eseguito da Claude Code alla fine di ogni risposta (hook Stop, in background)
# e alla chiusura della sessione (hook SessionEnd).
# Se ci sono modifiche: commit automatico, pull --rebase e push (mai forzato).
# In caso di conflitto non tocca nulla: il commit resta sul PC e verrà
# segnalato a Claude al prossimo avvio.

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ "${CLAUDE_AUTOSYNC:-1}" = "0" ] && exit 0
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] && exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

export GIT_TERMINAL_PROMPT=0
. "$(dirname "$0")/sync-comune.sh"

# Alla chiusura Claude concede pochissimo tempo agli hook: in quel caso
# ci si stacca in background e si lascia lavorare git con calma.
if [ "${1:-}" = "--stacca" ]; then
  if command -v setsid >/dev/null 2>&1; then
    setsid nohup bash "$0" </dev/null >/dev/null 2>&1 &
  else
    nohup bash "$0" </dev/null >/dev/null 2>&1 &
  fi
  exit 0
fi

prendi_lock || exit 0
trap libera_lock EXIT
operazione_git_in_corso && exit 0

salva_modifiche_locali "Sync automatico"
ha_commit_da_inviare || exit 0

if ! git push --quiet >/dev/null 2>&1; then
  # Probabilmente GitHub ha commit nuovi (dall'altro PC): li integro e riprovo.
  if git pull --rebase --quiet >/dev/null 2>&1; then
    git push --quiet >/dev/null 2>&1
  else
    git rebase --abort >/dev/null 2>&1   # conflitto: lascio tutto com'era
  fi
fi
exit 0
