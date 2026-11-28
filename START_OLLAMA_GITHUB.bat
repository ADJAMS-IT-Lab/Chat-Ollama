@echo off
set OLLAMA_HOST=127.0.0.1:11434
set OLLAMA_ORIGINS=https://adjams-it-lab.github.io,http://localhost:8765
echo Quit existing Ollama tray app before running this script.
ollama serve
pause
