"""Where the program, its data catalogues and the user's files live.

The JSON catalogues live in ``data/`` beside ``editor.py``; frozen
(PyInstaller one-file), they are unpacked with the bundle while settings and
icons stay next to the executable.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

PACKAGE_DIR = Path(__file__).resolve().parent
PROJECT_DIR = PACKAGE_DIR.parent
FROZEN = bool(getattr(sys, "frozen", False))
DATA_DIR = os.path.join(getattr(sys, "_MEIPASS", str(PROJECT_DIR)), "data")
USER_DIR = os.path.dirname(os.path.abspath(sys.executable)) if FROZEN else str(PROJECT_DIR)
