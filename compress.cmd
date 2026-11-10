@echo off
if defined VIRTUAL_ENV (
	set "PYTHON=%VIRTUAL_ENV%\Scripts\python.exe"
) else (
	set "PYTHON=%~dp0.venv\Scripts\python.exe"
)
if not exist "%PYTHON%" set "PYTHON=python"
"%PYTHON%" "%~dp0run.py" %*
