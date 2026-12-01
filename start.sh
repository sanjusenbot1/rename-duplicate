
#!/usr/bin/env bash
set -euo pipefail

PYTHON="/zakevenv/bin/python"

echo "Checking Python environment..."

if [[ ! -x "$PYTHON" ]]; then
    echo "ERROR: Python not found at $PYTHON"
    exit 1
fi

"$PYTHON" -c "import pymongo; print('PyMongo:', pymongo.version)"

if [[ "${RUN_UPDATE_SCRIPT:-false}" == "true" ]]; then
    "$PYTHON" update.py
fi

if [[ -z "${BOT_TOKEN:-}" ]]; then
    echo "ERROR: BOT_TOKEN NOT AVAILABLE IN CONTAINER"
else
    echo "SUCCESS: BOT_TOKEN AVAILABLE"
    echo "Token length: ${#BOT_TOKEN}"
fi

exec "$PYTHON" -m bot
