@echo off
setlocal

echo [CI] Installing dependencies...
pip install -r requirements.txt || goto fail

echo [CI] Running tests with pytest...
pytest tests || goto fail

echo CI passed.
exit /b 0

:fail
echo CI failed.
exit /b 1
