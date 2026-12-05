@echo off
rem Launch the Fortune's Weave save editor. Prefers uv, which creates the
rem Python 3.12 environment and installs zstandard on first run.
setlocal
cd /d "%~dp0"
where uv >nul 2>nul
if %errorlevel%==0 (
    uv sync --quiet
    if exist ".venv\Scripts\pythonw.exe" (
        start "" ".venv\Scripts\pythonw.exe" editor.py
        exit /b
    )
)
where pythonw >nul 2>nul
if %errorlevel%==0 (
    start "" pythonw editor.py
) else (
    start "" python editor.py
)
