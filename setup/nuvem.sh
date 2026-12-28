#!/usr/bin/env bash
# Prepara a sessão: /mnt/project-files passa a apontar para este repositório.
set -e
R="$(cd "$(dirname "$0")/.." && pwd)"
if [ -L /mnt/project-files ] || [ ! -e /mnt/project-files ]; then ln -sfn "$R" /mnt/project-files; fi
python3 -c "import PIL" 2>/dev/null || pip install -q pillow
[ "$(readlink -f /mnt/project-files)" = "$R" ] && echo "OK: /mnt/project-files -> $R" || echo "AVISO: /mnt/project-files já existe e não é este repositório"
for x in fotos/indice.png videos/kit/LEIA-ME.md videos/kit/gu.sf2 kit-artes/replay.py kit-artes/exemplos/thumb.json; do
  [ -e "$R/$x" ] || echo "FALTA: $x"
done
