# CI/CD Execution Notes

## Generated files and purpose
- requirements.txt: pinned CI dependencies (requests, pytest) for Python 3.14.2.
- src/__init__.py: makes the `src` package importable during test collection.
- .gitignore: excludes .venv/, logs/, and __pycache__/ from version control.
- logs/test_run.log: latest CI/CD run output captured from ci_pipeline.bat and cd_pipeline.bat.
- report.json: record of CI issues addressed in this run.

## How to view logs
- Inspect the captured run output with `Get-Content logs/test_run.log` or open logs/test_run.log in your editor.
- Re-run pipelines with the virtual environment by executing:
  - `$env:Path=(Resolve-Path '.\.venv\Scripts').Path + ';' + $env:Path; $env:PYTHONPATH=(Resolve-Path '.').Path; ci\ci_pipeline.bat; cd\cd_pipeline.bat`
