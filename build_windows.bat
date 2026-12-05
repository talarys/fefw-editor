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
  --add-data "data/unit_catalog.json;data" --add-data "data/unit_ids.json;data" --add-data "data/item_ids.json;data" --add-data "data/job_ids.json;data" ^
  --add-data "data/supports.json;data" --add-data "data/support_points.json;data" --add-data "data/item_stack.json;data" ^
  --add-data "data/flag_names.json;data" --add-data "data/skill_ids.json;data" --add-data "data/map_spots.json;data" ^
  --add-data "data/tutorial_names.json;data" --add-data "data/fast_travel_names.json;data" ^
  --add-data "data/deed_names.json;data" --add-data "data/ride_names.json;data" ^
  --add-data "data/boon_catalog.json;data" --add-data "data/facility_names.json;data" ^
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
