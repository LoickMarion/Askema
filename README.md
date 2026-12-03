# Askema

Askema is a desktop app that generates printable math worksheets as PDFs. Pick topics, choose how many questions and what difficulty, preview the page live, and export a ready-to-print worksheet with an answer key.

**[Download the latest release](https://github.com/LoickMarion/Askema/releases/latest)** · Website: https://askemamath.com

## Install

| Platform | File | Notes |
| --- | --- | --- |
| Windows | `Askema-<version>.msi` | Run the installer. |
| Ubuntu / Debian | `askema_<version>_amd64.deb` | `sudo apt install ./askema_<version>_amd64.deb`. Built on Ubuntu 24.04, so it needs a similarly recent system. |
| macOS (Apple Silicon) | `Askema-<version>-arm64.dmg` | Open the disk image and drag Askema to Applications. The app isn't notarized, so the first time you open it macOS asks you to confirm: go to System Settings > Privacy & Security and click "Open Anyway". Or install with Homebrew: `brew tap loickmarion/askema https://github.com/LoickMarion/askema` then `brew install --cask askema`. Step-by-step help: https://askemamath.com |

Askema works offline and bundles everything it needs to produce PDFs. It collects no data and never contacts a server.

## License

Askema is free for individuals (including self-employed tutors and people who sell the worksheets they make), and for public schools and non-profit education groups. Companies, for-profit education providers and publishers need a license, with a free 30-day trial. You own every worksheet you create. See [LICENSE.txt](LICENSE.txt) for the full terms.

## Third-party software

Askema includes open-source software such as Qt, PySide6, CairoSVG and TeX Live. Their licenses and versions are listed in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt). The source code of the LGPL and GPL components, in the exact versions shipped, is available from the [third-party release](https://github.com/LoickMarion/Askema/releases/tag/third-party). Those libraries are shipped as separate files that you may replace with your own builds.

## Contact

Questions, licensing, bug reports: contact@askemamath.com
