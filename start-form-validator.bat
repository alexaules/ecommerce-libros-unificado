@echo off
cd /d "%~dp0form-validator-react"
where npm >nul 2>&1 || (echo [ERROR] Node.js/npm no esta instalado o no esta en PATH. & pause & exit /b 1)
if not exist node_modules (
  echo Instalando dependencias de React...
  npm install
)
echo Iniciando validador (React + Vite) en http://localhost:5173 ...
npm run dev
