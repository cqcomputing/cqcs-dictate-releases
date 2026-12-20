# Third-party notices

CQCS Dictate itself is MIT licensed (see LICENSE). The installer also contains the parts below.
Paths are relative to the install folder, `%LOCALAPPDATA%\Programs\CQCS Dictate`.

| Part | Version | Licence | From | Licence text in the install |
| --- | --- | --- | --- | --- |
| Cohere Transcribe 2 Nano (speech model, GGUF Q4_K_M) | revision `e964315c` | Apache-2.0 | Model by Cohere and Cohere Labs: https://huggingface.co/CohereLabs/cohere-transcribe-2.0-nano. GGUF conversion by handy-computer: https://huggingface.co/handy-computer/cohere-transcribe-2.0-nano-gguf | `licenses\Apache-2.0.txt` |
| transcribe.cpp (speech engine and Python binding) | 0.6.0 | MIT, Copyright (c) 2026 The transcribe.cpp authors | https://github.com/handy-computer/transcribe.cpp | `lib\transcribe_cpp-0.6.0.dist-info\licenses\LICENSE` |
| ggml (tensor library inside transcribe.cpp) | bundled with 0.6.0 | MIT, Copyright (c) 2023-2026 The ggml authors | https://github.com/ggml-org/ggml | `lib\transcribe_cpp_native-0.6.0.dist-info\licenses\ggml\LICENSE` |
| miniz (inside transcribe.cpp) | bundled | MIT, Copyright 2013-2014 RAD Game Tools and Valve Software, 2010-2014 Rich Geldreich and Tenacious Software LLC | https://github.com/richgel999/miniz | `lib\transcribe_cpp_native-0.6.0.dist-info\licenses\src\third_party\miniz\LICENSE` |
| Silero VAD (inside transcribe.cpp, not used by this app) | bundled | MIT, Copyright (c) 2020-present Silero Team | https://github.com/snakers4/silero-vad | `lib\transcribe_cpp_native-0.6.0.dist-info\licenses\src\third_party\silero_vad\LICENSE` |
| Python (embeddable distribution, trimmed) | 3.12.10 | Python Software Foundation License Version 2 | https://www.python.org/downloads/release/python-31210/ | `python\LICENSE.txt` |
| libffi (inside Python's ctypes) | 3.4.x | MIT | https://github.com/libffi/libffi | `python\LICENSE.txt` |
| Tcl/Tk 8.6 (settings window, from python.org's `tcltk.msi`, without Tcl's http package) | 8.6.15 | Tcl/Tk licence (BSD style) | https://www.tcl.tk/software/tcltk/license.html | `licenses\Tcl-Tk.txt` |
| Outfit (app font, two weights cut from the variable font) | 2021 | SIL Open Font License 1.1, Copyright 2021 The Outfit Project Authors | https://github.com/Outfitio/Outfit-Fonts | `licenses\OFL-Outfit.txt` |
| zlib (inside Python) | bundled | zlib licence | https://zlib.net | `python\LICENSE.txt` |
| Microsoft Visual C++ runtime (`msvcp140.dll`, `vcruntime140.dll`, `vcruntime140_1.dll`) | 14.x | Microsoft Software License Terms. **Not open source.** Freely redistributable with applications | Visual Studio 2022 redistributable files | https://visualstudio.microsoft.com/license-terms/ |
| Inno Setup (installer and `unins000.exe`) | 6.x | Inno Setup License (permissive) | https://jrsoftware.org/isinfo.php | https://jrsoftware.org/files/is/license.txt |

## Notes

- The model is redistributed unmodified from the handy-computer GGUF conversion. Apache-2.0 asks
  that the licence travels with it, which is why `licenses\Apache-2.0.txt` is installed.
- The embeddable Python is trimmed: only the interpreter, the standard library archive, ctypes,
  queue, winsound and unicodedata are kept. OpenSSL, SQLite, bzip2, xz and expat are **not**
  shipped, so their notices do not apply to this installer.
- The Visual C++ runtime is the one closed-source part. It is the standard Windows C++ runtime that
  Python itself ships. Everything else, and the model, is open source.
- Prior art: the design follows Handy (https://github.com/cjpais/Handy, MIT). No Handy source code
  is included.

## Not in the installer

- `tests/data/reel.wav` and its transcript are test fixtures in the repository only.
- pytest, pywinauto and Inno Setup's compiler are build and test tools, not shipped.
