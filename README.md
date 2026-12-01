# Compressor-Multi

A multi-format file compressor with quality presets. Pure Python, with no external tools required.

## What it does

- PDFs: image downsampling, font deflate, and optimized output through PyMuPDF.
- Images: JPG, PNG, WebP, and AVIF, with quality adjustment and format conversion.
- Archives: ZIP, 7Z, and TAR.GZ with compression levels.
- Documents: image compression inside DOCX and XLSX files.
- Interactive menu for guided file selection.
- Batch processing with concurrent workers and recursive directory scan.
- Reports with ratios and duration, plus optional JSON export.

## Requirements

Python 3.10 to 3.12. The recommended installer is uv.

## Install

```bash
uv tool install --python 3.12 "git+https://github.com/monority/tools-compressor-multi.git"
```

From a local clone:

```bash
git clone https://github.com/monority/tools-compressor-multi.git
cd tools-compressor-multi
uv tool install --python 3.12 .
```

If the `compress` command is not found, run `uv tool update-shell` and reopen the terminal.

For development, create a virtual environment and install the test dependencies:

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -e ".[dev]"
python -m pytest
```

On Windows, activate the environment with `.venv\Scripts\Activate.ps1` or `.venv\Scripts\activate.bat`.

## Usage

```bash
# Interactive menu
compress menu

# Compress a file
compress file.pdf

# Choose a quality preset and output path
compress file.pdf -q best -o output.pdf

# Compress a directory recursively with four workers and a JSON report
compress ./documents -b -q balanced -w 4 --report-json report.json

# Prompt for options
compress --interactive
```

The repository includes an `input/` directory used by default by the menu. Results are written to `output/` unless another path is given. Both directories are ignored by Git.

Quality levels: `fast`, `balanced` (default), `best`, and `custom`.

## Limitations

- No video or audio re-encoding.
- No HEIC without the `pillow-heif` addon.
- PDF compression does not require Ghostscript.

## Development

Run `python -m pytest` from the repository root. CI tests Python 3.10 to 3.12 and reports coverage.

## License

No license file is included in this repository.
