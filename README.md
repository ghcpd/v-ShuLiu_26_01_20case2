# Calculator Project - CI/CD Documentation

## Overview

This project is a simple Python calculator module with full CI/CD pipeline support.

## Generated Files

| File | Purpose |
|------|---------|
| `.venv/` | Python virtual environment with all dependencies isolated from system Python |
| `.gitignore` | Specifies files and directories to exclude from Git version control |
| `pyproject.toml` | Project configuration including pytest settings for proper module imports |
| `src/__init__.py` | Makes the `src` directory a proper Python package for imports |
| `logs/test_run.log` | Contains output from CI/CD pipeline executions |
| `report.json` | Documents all CI/CD issues identified and fixed |

## Dependencies

The project uses Python 3.14.2 with the following packages (defined in `requirements.txt`):

- `requests==2.32.3` - HTTP library
- `pytest==8.3.5` - Testing framework

## How to Check Logs

Test results and pipeline execution logs are stored in `logs/test_run.log`.

### Viewing Logs

**Windows Command Prompt:**
```cmd
type logs\test_run.log
```

**PowerShell:**
```powershell
Get-Content .\logs\test_run.log
```

**View last N lines (PowerShell):**
```powershell
Get-Content .\logs\test_run.log -Tail 20
```

## Running the CI/CD Pipelines

### Prerequisites

1. Activate the virtual environment:
   ```powershell
   .\.venv\Scripts\Activate.ps1
   ```

### CI Pipeline (Tests)

```cmd
.\ci\ci_pipeline.bat
```

This will:
- Install dependencies from `requirements.txt`
- Run all unit tests with pytest

### CD Pipeline (Deployment/Demo)

```cmd
.\cd\cd_pipeline.bat
```

This will:
- Run the calculator demo to verify the application works

## CI/CD Issues Fixed

See `report.json` for a detailed breakdown of all issues identified and resolved:

1. **CI-001**: Added missing `pytest` dependency to `requirements.txt`
2. **CI-002**: Created `src/__init__.py` to make `src` a proper Python package
3. **CI-003**: Added `pyproject.toml` with pytest configuration for pythonpath
4. **CI-004**: Created `.gitignore` to exclude `.venv/` and other generated files

## Project Structure

```
├── .gitignore              # Git ignore rules
├── .venv/                  # Virtual environment (not tracked in Git)
├── pyproject.toml          # Project configuration
├── README.md               # This file
├── report.json             # CI/CD fix report
├── requirements.txt        # Python dependencies
├── cd/
│   └── cd_pipeline.bat     # CD pipeline script
├── ci/
│   └── ci_pipeline.bat     # CI pipeline script
├── logs/
│   └── test_run.log        # Pipeline execution logs
├── src/
│   ├── __init__.py         # Package initializer
│   └── calculator.py       # Calculator module
└── tests/
    └── test_calculator.py  # Unit tests
```
