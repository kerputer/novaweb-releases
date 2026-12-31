# LAME

NovaWeb's Windows downloads include `libmp3lame.dll`, an unmodified build of LAME 4.0 (LGPL, version 2 or later).

- Licence: `COPYING` in this folder.
- Source: `https://downloads.sourceforge.net/project/lame/lame/4.0/lame-4.0.tar.gz`, SHA-256 `3df5124d5ad3a98312ffd7ba6a9b36230e4f8a3e66d3ce0f425e336c32d216eb`.
- How the library was built: `build_lame.sh` in this folder (library only, no source changes; Windows build with the MinGW-w64 cross compiler).

You may replace the DLL next to `NovaWeb.exe` with your own build of LAME.
