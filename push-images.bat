@echo off
REM ============================================================
REM  push-images : envoie toutes les nouvelles captures vers GitHub
REM  Il suffit de double-cliquer sur ce fichier.
REM ============================================================

cd /d "%~dp0"

echo.
echo === Envoi de tes captures vers GitHub... ===
echo.

git add -A

REM On ne commit/pousse que s'il y a vraiment du nouveau
git diff --cached --quiet
if %errorlevel%==0 (
    echo Rien de nouveau a envoyer. Tout est deja a jour !
    echo.
    pause
    exit /b 0
)

git commit -m "Ajout captures %date% %time%"
git push

echo.
echo === Termine ! Tes captures sont en ligne. ===
echo.
pause
