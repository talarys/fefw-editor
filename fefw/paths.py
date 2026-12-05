"""Where the program, its data catalogues and the user's files live.

Unfrozen, the JSON catalogues sit beside ``editor.py`` in the repository root;
frozen (PyInstaller one-file), they are unpacked to ``sys._MEIPASS`` while
settings and icons stay next to the executable.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

PACKAGE_DIR = Path(__file__).resolve().parent
PROJECT_DIR = PACKAGE_DIR.parent
FROZEN = bool(getattr(sys, "frozen", False))
DATA_DIR = getattr(sys, "_MEIPASS", str(PROJECT_DIR))
USER_DIR = os.path.dirname(os.path.abspath(sys.executable)) if FROZEN else str(PROJECT_DIR)
