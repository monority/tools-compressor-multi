<h1 align="center">
Compressor-Multi
</h1>


<p align="center">
  <img src="./logo-compressor.svg" width="120"/>
</p>

Multi-format file compressor with dynamic quality presets. Pure Python, zero external tools required.

## Features
- **PDF Priority**: Image downsampling, font deflate, optimized output via PyMuPDF
- **Images**: JPG/PNG/WebP/AVIF with quality adjustment and format conversion
- **Archives**: ZIP/7Z/TAR.GZ with compression levels
- **Documents**: DOCX/XLSX internal image compression
- **Interactive Menu**: `compress menu` for guided file selection
- **Batch Processing**: Concurrent workers, recursive directory scan
- **Reports**: Compression ratios, time, optional JSON export

## Interactive Menu

After installing the application and activating its virtual environment, run:

```bash
compress menu
```

In Windows PowerShell, if you prefer not to activate the environment, run this from the repository directory:

```powershell
.\compress.cmd menu
```
Options:
1. Select and compress a single file
2. Compress all files in input directory
3. Compress files in a specific directory
4. Show supported formats
5. Exit

## Installation

Requirements: Python 3.10, 3.11, or 3.12 and Git. Other Python versions are not currently supported. Run these commands in a terminal:

Check `python --version` first. If it is not Python 3.10, 3.11, or 3.12, select a supported interpreter explicitly (for example, `py -3.12 -m venv .venv` on Windows).

Clone the repository and create a virtual environment:

```bash
git clone https://github.com/monority/tools-compressor-multi.git
cd tools-compressor-multi
python -m venv .venv
```

Activate it using the command for your shell:

```powershell
# Windows PowerShell
.\.venv\Scripts\Activate.ps1
```

```bat
:: Windows Command Prompt
.venv\Scripts\activate.bat
```

```bash
# macOS / Linux
source .venv/bin/activate
```

Install the application and its dependencies from the repository root:

```bash
python -m pip install --upgrade pip
python -m pip install .
```

To install directly from Git without cloning first, create and activate a virtual environment as shown above (skip the clone and `cd` commands), then run:

```bash
python -m pip install "git+https://github.com/monority/tools-compressor-multi.git"
```

For development, install the test dependencies and run the test suite:

```bash
python -m pip install ".[dev]"
python -m pytest
```

## Usage
```bash
# Interactive menu
compress menu

# Compress a file
compress file.pdf

# Choose a quality preset and output path
compress file.pdf -q best -o output.pdf

# JSON report
compress ./documents -b -q balanced --report-json report.json

# Recursively compress a directory using four workers
compress ./documents -b -q balanced -w 4

# Prompt for options
compress --interactive
```

When no output path is supplied, results are written to an `output` directory in the current working directory. The menu uses an `input` directory there when it exists; otherwise, it uses the current directory.

## Quality Levels
- `fast`: Quick compression, larger files
- `balanced`: Default tradeoff
- `best`: Maximum compression, slower
- `custom`: Define your own parameters

## Limitations
- No video/audio re-encoding (requires FFmpeg)
- No HEIC without `pillow-heif` addon
- PDF compression uses PyMuPDF (no Ghostscript needed)

## Development
Run the test suite from the repository root with `python -m pytest`. GitHub Actions tests Python 3.10-3.12 and reports coverage.
