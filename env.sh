# Common environment for bash & zsh (POSIX sh compatible)
# Keep this file free of bash/zsh-specific syntax.

# ---- Encoding (avoid garbled unicode in some pipelines) ----
export PYTHONIOENCODING=utf-8

# ---- Conda init (NO auto-activate) ----
if [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
  . "$HOME/miniconda3/etc/profile.d/conda.sh"
else
  if [ -d "$HOME/miniconda3/bin" ]; then
    PATH="$HOME/miniconda3/bin:$PATH"
  fi
fi

# ---- CUDA ----
if [ -d /usr/local/cuda/bin ]; then
  PATH="/usr/local/cuda/bin:$PATH"
fi
if [ -d /usr/local/cuda/lib64 ]; then
  LD_LIBRARY_PATH="/usr/local/cuda/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  export LD_LIBRARY_PATH
fi

# ---- TeX Live 2025 ----
if [ -d /usr/local/texlive/2025/bin/x86_64-linux ]; then
  PATH="/usr/local/texlive/2025/bin/x86_64-linux:$PATH"
  MANPATH="/usr/local/texlive/2025/texmf-dist/doc/man${MANPATH:+:$MANPATH}"
  INFOPATH="/usr/local/texlive/2025/texmf-dist/doc/info${INFOPATH:+:$INFOPATH}"
  export MANPATH INFOPATH
fi

# ---- WSLg HiDPI for Qt (Matplotlib backend: qtagg / QtAgg) ----
# Windows scaling 150% => factor 1.5, DPI ≈ 144
# If you ever want to disable quickly, comment these 3 lines.
export QT_AUTO_SCREEN_SCALE_FACTOR=0
export QT_SCALE_FACTOR=1.5
export QT_FONT_DPI=144

# ---- Optional OpenGL compatibility (enable ONLY if you see GL errors) ----



