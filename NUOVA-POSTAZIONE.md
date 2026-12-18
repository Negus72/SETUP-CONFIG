# Preparare una nuova postazione Windows

Procedura usata per il PC 06566-01 (2026-12-18). Claude può eseguirla da solo:
chiedigli "prepara questa postazione seguendo NUOVA-POSTAZIONE.md".

1. Installa Git (con Git Bash) e GitHub CLI:
   ```powershell
   winget install --id Git.Git -e --source winget
   winget install --id GitHub.cli -e --source winget
   ```
2. Accedi a GitHub (si conferma nel browser con un codice) e collega git:
   ```powershell
   gh auth login --hostname github.com --git-protocol https --web
   gh auth setup-git
   ```
3. Identità dei commit, uguale su tutti i PC:
   ```powershell
   git config --global user.name "Alberto"
   git config --global user.email "128431282+Negus72@users.noreply.github.com"
   ```
4. Clona i repository nella cartella utente, **fuori da OneDrive**:
   ```powershell
   cd $HOME
   git clone https://github.com/Negus72/Claude-GitHub.git
   git clone https://github.com/Negus72/Vectorworks.git
   git clone https://github.com/Negus72/Blender.git
   git clone https://github.com/Negus72/SETUP-CONFIG.git
   git clone https://github.com/Negus72/DEPENCE.git
   ```
5. Pulsanti **Stato** e **Sync** sopra il prompt di Claude: copia la cartella
   `mods/pulsanti-sync` di questo repository in `%USERPROFILE%\.claude\mods\pulsanti-sync`
   e aggiungi a `%USERPROFILE%\.claude\settings.json`:
   ```json
   "env": { "CLAUDE_CODE_PLUGIN_DIRS": "C:\\Users\\<utente>\\.claude\\mods\\pulsanti-sync" }
   ```
6. Riavvia l'app Claude, apri una sessione Code in ogni repository e conferma
   che ti fidi della cartella. All'avvio deve comparire
   "Sync automatica: repository aggiornato da GitHub".

La cartella OneDrive aziendale si sincronizza da sola con l'account Microsoft:
basta verificare che sia presente.
