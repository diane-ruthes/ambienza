@echo off
REM ============================================================
REM  Ambienza Solucoes Ambientais - Publicar no GitHub
REM  Diane Ruthes
REM ============================================================
chcp 65001 >nul
setlocal

cd /d "%~dp0"

echo.
echo ============================================================
echo   AMBIENZA - Publicacao do portfolio no GitHub
echo ============================================================
echo.

REM --- Limpa qualquer .git anterior corrompido ---
if exist ".git" (
    echo Removendo pasta .git anterior...
    rmdir /s /q ".git" 2>nul
)

REM --- Verifica se git esta instalado ---
where git >nul 2>nul
if errorlevel 1 (
    echo [ERRO] Git nao encontrado. Instale primeiro: https://git-scm.com/download/win
    pause
    exit /b 1
)

REM --- Pede o usuario do GitHub ---
set /p GH_USER="Digite seu usuario do GitHub (ex.: dianeruthes): "
if "%GH_USER%"=="" (
    echo Usuario nao informado. Cancelando.
    pause
    exit /b 1
)

set /p GH_REPO="Nome do repositorio (Enter para 'ambienza'): "
if "%GH_REPO%"=="" set GH_REPO=ambienza

echo.
echo Sera publicado em: https://github.com/%GH_USER%/%GH_REPO%
echo.
echo IMPORTANTE: o repositorio "%GH_REPO%" precisa existir no GitHub
echo (vazio, sem README inicial). Crie em: https://github.com/new
echo.
set /p OK="Repositorio ja foi criado no GitHub? (s/n): "
if /i not "%OK%"=="s" (
    echo Crie o repositorio em https://github.com/new e rode novamente.
    pause
    exit /b 0
)

echo.
echo --- Inicializando repositorio local ---
git init -b main
git config user.name "Diane Ruthes"
git config user.email "dianeruthes.florestal@gmail.com"

echo --- Adicionando arquivos ---
git add .

echo --- Fazendo commit ---
git commit -m "Portfolio inicial - Ambienza Solucoes Ambientais"

echo --- Conectando ao GitHub ---
git remote add origin https://github.com/%GH_USER%/%GH_REPO%.git

echo.
echo --- Enviando para o GitHub ---
echo Se o navegador abrir, faca login na sua conta GitHub para autorizar.
echo.
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERRO] Falhou o envio. Verifique:
    echo  1. O repositorio %GH_REPO% existe em https://github.com/%GH_USER%
    echo  2. Voce esta autenticado (rode: git config --global credential.helper manager)
    pause
    exit /b 1
)

echo.
echo ============================================================
echo   SUCESSO! Arquivos enviados para:
echo   https://github.com/%GH_USER%/%GH_REPO%
echo ============================================================
echo.
echo PROXIMO PASSO: ativar GitHub Pages
echo  1. Abra: https://github.com/%GH_USER%/%GH_REPO%/settings/pages
echo  2. Em "Source" selecione: Deploy from branch
echo  3. Branch: main / (root) - clique em Save
echo  4. Em poucos minutos sua pagina estara em:
echo     https://%GH_USER%.github.io/%GH_REPO%/
echo.
pause
endlocal
