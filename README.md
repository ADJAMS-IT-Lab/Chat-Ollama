# SHARE MY LANGUAGE — Ollama V1.1

Two simulated members, one browser, real local AI translation. Static HTML/CSS/JS. No paid API. No remote member backend.

## Installation Windows — ordre exact des fichiers BAT

### STEP 00 — Préparation

Décompresser le ZIP. Installer [Ollama pour Windows](https://ollama.com/download/windows) et démarrer Ollama. Python 3 est nécessaire uniquement pour START_LOCAL.bat ; WAMP ou GitHub Pages peuvent le remplacer.

### STEP 01 — INSTALL_WINDOWS.bat (une seule fois)

Double-cliquer sur `INSTALL_WINDOWS.bat`. Il vérifie la présence de la commande Ollama et télécharge le modèle `qwen3:4b` avec `ollama pull qwen3:4b`. Attendre la fin du téléchargement. En cas d'erreur, vérifier qu'Ollama fonctionne et relancer le BAT.

### STEP 02 — START_OLLAMA_GITHUB.bat (à chaque session LIVE)

Quitter Ollama via son icône dans la barre des tâches Windows (Quit Ollama), puis double-cliquer sur `START_OLLAMA_GITHUB.bat`.

Ce script configure :

```bat
set OLLAMA_HOST=127.0.0.1:11434
set OLLAMA_ORIGINS=https://adjams-it-lab.github.io,http://localhost:8765
ollama serve
```

**Laisser cette fenêtre CMD ouverte.** Si le port est déjà occupé, arrêter l'instance Ollama existante avant de relancer. Pour vérifier le serveur : `curl http://localhost:11434/api/tags`.

### STEP 03 — START_LOCAL.bat (test local uniquement)

Double-cliquer sur `START_LOCAL.bat`. Il ouvre le navigateur et lance le serveur HTTP statique Python :

```bat
py -3 -m http.server 8765 --bind 127.0.0.1
```

**Laisser cette deuxième fenêtre CMD ouverte.** Ouvrir ou actualiser [http://localhost:8765](http://localhost:8765) une fois le serveur démarré. Avec WAMP, servir le dossier et ajouter son origine exacte à OLLAMA_ORIGINS avant de redémarrer Ollama.

### STEP 04 — Test Alex & Yuki

1. Dans AI & voice settings, conserver Endpoint `http://localhost:11434`.
2. Cliquer sur **Detect models / test**, sélectionner `qwen3:4b`, puis **Ollama live**.
3. Alex écrit en français : `Bonjour Yuki !` ; Yuki écrit en japonais : `こんにちは、アレックス！`.
4. Tester les traductions, la phonétique, le coach et la lecture TTS. Régler les voix indépendamment (Male/Female/Auto selon disponibilité), Volume, Speed et Pitch. Aucun microphone ni STT.
5. En mode Demo, les phrases exemples fonctionnent sans Ollama.

### Résumé — Local vs GitHub

| BAT | LOCAL | GITHUB LIVE |
|---|---|---|
| INSTALL_WINDOWS.bat | Première fois | Première fois |
| START_OLLAMA_GITHUB.bat | Oui | Oui |
| START_LOCAL.bat | Oui (ou WAMP) | Non |

Pour arrêter la session locale, utiliser Ctrl+C dans les deux fenêtres serveur. Le mode DEMO sur GitHub ne nécessite aucun BAT.

## GitHub Pages
Upload the contents of this package directly to the root of `ADJAMS-IT-Lab/Chat-Ollama`. Preserve the existing GPL-3.0 LICENSE. Commit and push to the branch configured for Pages. Verify the Pages deployment in Settings > Pages.
Proposed demo URL (not deployed or verified): https://adjams-it-lab.github.io/Chat-Ollama/

## Limits and privacy
Browser restrictions on HTTPS-to-loopback requests may require local network permission or local HTTP hosting. Do not expose Ollama publicly or set wildcard origins. The allowlist grants access to the entire specified origin, not just one repository path. Chat is stored in browser localStorage, not encrypted; clear history on shared PCs. AI translations can be wrong. Voice availability and privacy depend on the browser/OS voice. No STT or remote member authentication in this release. See docs/help.html for troubleshooting and tests.

## One-click demo
Use either sample phrase button on the home page to test both member panels without Ollama.

## V1.1 voice controls
Each member has independent voice preference, manual voice selection, volume, speed, pitch, test and optional auto-speak. Gender is inferred from known voice names, not guaranteed by the browser. Stop speaking cancels the browser queue. No microphone or STT. Writing language can differ from the receiving language.
