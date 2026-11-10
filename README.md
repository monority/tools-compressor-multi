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

## Installation

The recommended installation uses [uv](https://docs.astral.sh/uv/getting-started/installation/). It creates an isolated environment, installs the dependencies, and exposes the `compress` command without requiring manual virtual-environment activation. The project requires Python 3.10-3.12; uv can provide Python 3.12 if needed.

Install uv once if it is not already available:

```powershell
# Windows with WinGet
winget install --id astral-sh.uv --exact
```

For macOS and Linux, follow the [official uv installation guide](https://docs.astral.sh/uv/getting-started/installation/).

Install the latest version directly from GitHub:

```bash
uv tool install --python 3.12 "git+https://github.com/monority/tools-compressor-multi.git"
```

Or, from a local clone, run this from the repository root:

```bash
git clone https://github.com/monority/tools-compressor-multi.git
cd tools-compressor-multi
uv tool install --python 3.12 .
```

If the command is not found after installation, add uv's executable directory to `PATH` and reopen the terminal:

```bash
uv tool update-shell
```

After installation, launch the menu:

```bash
compress menu
```

### Development Install

For contributors, clone the repository, create and activate a Python 3.10-3.12 virtual environment, then install the project with its test dependencies:

```bash
git clone https://github.com/monority/tools-compressor-multi.git
cd tools-compressor-multi
python -m venv .venv
```

Activate the environment for your shell:

```powershell
.\.venv\Scripts\Activate.ps1
```

```bat
.venv\Scripts\activate.bat
```

```bash
source .venv/bin/activate
```

```bash
python -m pip install -e ".[dev]"
python -m pytest
```

## Interactive Menu

After installation, run `compress menu`. The menu lets you compress a single file, process an input directory, select another directory, or view supported formats.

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

The repository includes an `input/` directory; put files to compress there and the interactive menu uses it by default. The application creates `output/` automatically when launched and writes results there unless an output path is specified. Files in both directories are ignored by Git.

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
