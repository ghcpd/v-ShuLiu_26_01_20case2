@echo off
setlocal

echo [CD] Running calculator demo...
python -m src.calculator || goto fail

echo CD passed.
exit /b 0

:fail
echo CD failed.
exit /b 1
