cat > start.sh <<'EOF'
#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE_DIR="$(cd "$PROJECT_DIR/../.." && pwd)"

# Activate the existing virtual environment
if [ ! -f "$WORKSPACE_DIR/.venv/bin/activate" ]; then
    echo "Virtual environment not found. Please run initial setup."
    exit 1
fi

source "$WORKSPACE_DIR/.venv/bin/activate"

# Check environment configuration
if [ ! -f "$PROJECT_DIR/.env" ]; then
    cp "$PROJECT_DIR/.env.example" "$PROJECT_DIR/.env"
fi

# Start WIC
cd "$PROJECT_DIR"
python run.py
EOF
