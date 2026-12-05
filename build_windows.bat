@echo off
rem Build the Windows executable locally. Requires uv: https://docs.astral.sh/uv/
setlocal
cd /d "%~dp0"

where uv >nul 2>nul
if errorlevel 1 (
    echo uv is not installed. Install it with:
    echo     winget install --id=astral-sh.uv -e
    pause
    exit /b 1
)

echo Installing the build environment...
uv sync --group build
if errorlevel 1 goto failed

echo Building the executable...
uv run pyinstaller --noconfirm --onefile --windowed --name "FEFW Save Editor" ^
  --add-data "unit_catalog.json;." --add-data "unit_ids.json;." --add-data "item_ids.json;." --add-data "job_ids.json;." ^
  --add-data "supports.json;." --add-data "support_points.json;." --add-data "item_stack.json;." ^
  --add-data "flag_names.json;." --add-data "skill_ids.json;." --add-data "map_spots.json;." ^
  --add-data "tutorial_names.json;." --add-data "fast_travel_names.json;." ^
  --add-data "deed_names.json;." --add-data "ride_names.json;." ^
  --add-data "boon_catalog.json;." --add-data "facility_names.json;." ^
  editor.py
if errorlevel 1 goto failed

echo.
echo Built: dist\FEFW Save Editor.exe
echo Optional: copy the icons folder next to the exe for item and unit images.
pause
exit /b 0

:failed
echo.
echo Build failed. See the messages above.
pause
exit /b 1
