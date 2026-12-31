# Third-party software and fonts in NovaWeb

NovaWeb includes or installs the following. Each stays under its own licence.

## LAME MP3 encoder (Windows downloads)

- **What:** LAME 4.0, used by NovaWeb's MP3 recorder. It ships as a separate library file (`libmp3lame.dll`) next to `NovaWeb.exe` and is loaded when the program runs. Nothing of LAME is built into NovaWeb itself.
- **Licence:** GNU Lesser General Public License, version 2 or later. Full text: [third-party/lame/COPYING](third-party/lame/COPYING). A copy is also installed in the `licenses` folder of the program.
- **Source:** the unmodified official release, `https://downloads.sourceforge.net/project/lame/lame/4.0/lame-4.0.tar.gz` (SHA-256 `3df5124d5ad3a98312ffd7ba6a9b36230e4f8a3e66d3ce0f425e336c32d216eb`). The script that built the library from it, with no source changes, is [third-party/lame/build_lame.sh](third-party/lame/build_lame.sh).
- **Your rights:** you may replace `libmp3lame.dll` with your own build of LAME; NovaWeb will load it.
- Project page: https://lame.sourceforge.io/

## FTDI USB serial driver (Windows installer)

- **What:** FTDI's CDM driver package (VCP and D2XX), version 2.12.36.20, WHQL certified, unmodified. The installer offers to install it for the Aria's or Oasis's USB chip and shows its licence first.
- **Licence:** FTDI's driver licence terms: [third-party/ftdi/FTDI-LICENCE.txt](third-party/ftdi/FTDI-LICENCE.txt). Source: https://ftdichip.com/driver-licence-terms-details/
- The driver is FTDI's and is provided for use with genuine FTDI components only.

## Flutter, Dart and open-source packages

NovaWeb is built with Flutter and Dart (BSD-style licences) and with open-source packages from pub.dev. The licence texts of everything built into the current version are in [third-party/FLUTTER-PACKAGES-NOTICES.txt](third-party/FLUTTER-PACKAGES-NOTICES.txt). The same notices travel inside every download.

## Fonts

All under the SIL Open Font License 1.1; texts in [third-party/fonts/](third-party/fonts/).

- Barlow
- Antonio
- Chakra Petch
- Saira Condensed

## Microsoft Visual C++ runtime (Windows downloads)

The Windows downloads include Microsoft's Visual C++ runtime libraries (`msvcp140.dll`, `vcruntime140.dll`, `vcruntime140_1.dll`), redistributed under Microsoft's terms for those files.
