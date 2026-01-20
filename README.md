# CI/CD Pipeline Project

This project contains a calculator module with CI/CD pipelines for testing and deployment.

## Project Structure

```
├── .gitignore              # Git ignore rules for venv, cache, logs
├── .venv/                  # Python virtual environment (not tracked in git)
├── requirements.txt        # Python dependencies
├── report.json             # CI/CD issues report
├── README.md               # This file
├── ci/
│   └── ci_pipeline.bat     # Continuous Integration pipeline
├── cd/
│   └── cd_pipeline.bat     # Continuous Deployment pipeline
├── src/
│   ├── __init__.py         # Package initializer
│   └── calculator.py       # Calculator module
├── tests/
│   ├── __init__.py         # Package initializer
│   └── test_calculator.py  # Unit tests for calculator
└── logs/
    └── test_run.log        # CI/CD execution logs
```

## Generated Files Overview

| File | Purpose |
|------|---------|
| `.gitignore` | Excludes virtual environment, Python cache, logs, and IDE files from version control |
| `.venv/` | Clean Python virtual environment with all dependencies installed |
| `src/__init__.py` | Makes `src/` a Python package for proper module imports |
| `tests/__init__.py` | Makes `tests/` a Python package for test discovery |
| `logs/test_run.log` | Contains timestamped output from CI/CD pipeline executions |
| `report.json` | Documents all CI/CD issues that were identified and fixed |

## How to Check Logs

View the CI/CD execution logs by opening the log file:

```bash
# Windows Command Prompt
type logs\test_run.log

# PowerShell
Get-Content logs\test_run.log

# Or simply open logs/test_run.log in any text editor
```

The log file contains:
- Timestamp of each pipeline execution
- CI pipeline output (dependency installation, pytest results)
- CD pipeline output (calculator demo execution)
- Final summary with pass/fail status

## Running the Pipelines

### Activate Virtual Environment

```powershell
# Windows PowerShell
.\.venv\Scripts\Activate.ps1

# Windows Command Prompt
.\.venv\Scripts\activate.bat
```

### Run CI Pipeline

```bash
.\ci\ci_pipeline.bat
```

This will:
1. Install dependencies from `requirements.txt`
2. Run pytest unit tests

### Run CD Pipeline

```bash
.\cd\cd_pipeline.bat
```

This will:
1. Execute the calculator demo

## Dependencies

- **Python**: 3.14.2
- **requests**: 2.32.3 - HTTP library for Python
- **pytest**: 8.3.5 - Testing framework

## CI/CD Issues Fixed

See [report.json](report.json) for detailed documentation of all issues that were identified and fixed:

1. **CI-001**: Added missing `pytest` dependency to requirements.txt
2. **CI-002**: Created `src/__init__.py` to make src a proper Python package
3. **CI-003**: Created `tests/__init__.py` for proper test discovery
4. **CD-001**: Created `.gitignore` to exclude build artifacts from version control
