# Funzioni condivise dagli script di sincronizzazione (non eseguire da solo).

DIR_GIT="$(git rev-parse --git-dir)"
LOCK="$DIR_GIT/claude-sync.lock"

prendi_lock() {
  # Un lock più vecchio di 10 minuti è rimasto da un processo interrotto.
  if [ -d "$LOCK" ] && [ -n "$(find "$LOCK" -maxdepth 0 -mmin +10 2>/dev/null)" ]; then
    rmdir "$LOCK" 2>/dev/null
  fi
  mkdir "$LOCK" 2>/dev/null
}

libera_lock() { rmdir "$LOCK" 2>/dev/null; }

operazione_git_in_corso() {
  [ -d "$DIR_GIT/rebase-merge" ] || [ -d "$DIR_GIT/rebase-apply" ] || [ -f "$DIR_GIT/MERGE_HEAD" ]
}

salva_modifiche_locali() {
  if [ -n "$(git status --porcelain)" ]; then
    git add -A >/dev/null 2>&1
    git commit --quiet -m "$1 ($(hostname), $(date '+%Y-%m-%d %H:%M'))" >/dev/null 2>&1
  fi
}

ha_commit_da_inviare() {
  git rev-parse --abbrev-ref --symbolic-full-name '@{u}' >/dev/null 2>&1 || return 1
  [ -n "$(git rev-list '@{u}..HEAD' 2>/dev/null)" ]
}
