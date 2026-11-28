@echo off
where ollama >nul 2>&1 || (echo Install Ollama from https://ollama.com/download/windows & start https://ollama.com/download/windows & pause & exit /b 1)
ollama pull qwen3:4b
pause
