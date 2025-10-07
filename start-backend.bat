@echo off
cd /d "%~dp0backend-ci4"
where php >nul 2>&1 || (echo [ERROR] PHP no esta instalado o no esta en PATH. & pause & exit /b 1)
if not exist vendor (
  echo Instalando dependencias PHP...
  composer install
)
if not exist .env (
  copy .env.example .env
)
echo Iniciando backend (CodeIgniter 4)...
php spark serve
