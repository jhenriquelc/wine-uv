# wine-uv

Creates Wine prefix with [uv](https://docs.astral.sh/uv/) accessible through `wuv` to help running Python projects for Windows under Linux.

## Usage

* `wuv` runs uv through Wine;
* `wuvx` runs uvx through Wine;
* `wuvw` runs uvw through Wine;
* `wuv-wine` runs Wine with wine-uv's prefix set.

## Installation

1. Clone this repo
2. cd into the directory
3. make sure you have Wine installed (tested with 11.0-staging)
4. run `./install.sh`

## How ts works

1. Creates a Wine Prefix under `~/.pywine`
2. Downloads and installs Python and uv into that
3. Adds some helper scripts to `~/.local/bin`
4. When running uv, sets the venv path to `.wvenv` to not conflict with uv outside Wine

## Maintenance

* Currently installs Python *3.14.3* by default. Change in `initialize-prefix.sh`.
  * Installation currently relies on the deprecated exe installer, which [may be removed as soon as version 3.16](https://www.python.org/downloads/release/python-3140/#:~:text=Python%20install%20manager), other methods require more work because they rely on Powershell.
* Run `wuv-wine pip install --upgrade uv` every now and then to upgrade uv.
* Instead of installing uv through pip it's probably a better idea to use the [prebuilt uv binaries](https://github.com/astral-sh/uv/releases) without a default Python version, and allow uv to download it and make it available.
  * Sadly I'd have to learn how the heck to add the folder to PATH on Windows to make this work without constant exe paths
  * This would also stop python shortcuts from being added by Wine as .desktop files into the applications folder
  * I'll do this in a future version lol I just want a proof-of-concept right now to build some of my private apps without having to boot my Windows VM.

## Known Issues

### Qt Apps

* The latest PyQt6 versions crash because they require `icuuc.dll`, which has been [bundled into Wine since version 11.5](https://www.winehq.org/news/2026032001#:~:text=Bundled%20ICU%20libraries). Update Wine or copy the missing DLLs to fix.
