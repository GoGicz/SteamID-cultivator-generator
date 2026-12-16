@echo off
cd /d "%~dp0"
echo Close the game and developer editor before continuing.
echo This creates cache/world.relationships.db and never replaces world.db.
echo Keep the original cache as a backup. Allow several minutes and spare disk space.
pause
python storage.py --relationships-copy "cache/world.relationships.db"
if errorlevel 1 (
  echo Conversion did not complete. Your original save was not replaced.
) else (
  echo Copy validated. See README.md for instructions to use it in a fresh cache.
)
pause
