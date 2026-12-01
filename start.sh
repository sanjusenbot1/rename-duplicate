
#!/usr/bin/env bash
set -euo pipefail

PYTHON="/zakevenv/bin/python"

if [[ ! -x "$PYTHON" ]]; then
    echo "ERROR: Python environment not found: $PYTHON"
    exit 1
fi

"$PYTHON" -c "import pymongo; print('PyMongo:', pymongo.version)"

if [[ "${RUN_UPDATE_SCRIPT:-false}" == "true" ]]; then
    "$PYTHON" update.py
fi

exec "$PYTHON" -m bot
