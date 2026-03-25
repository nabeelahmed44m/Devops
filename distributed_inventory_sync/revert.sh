#!/bin/bash
# distributed_inventory_sync/revert.sh
set -e

# Get the project root
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
ENV_DIR="$SCRIPT_DIR/environment"

# Helper function for text replacement
replace_in_file() {
    local file=$1
    local search=$2
    local replace=$3
    python3 -c "import sys; content = sys.stdin.read(); sys.stdout.write(content.replace(sys.argv[1], sys.argv[2]))" "$search" "$replace" < "$file" > "$file.tmp" && mv "$file.tmp" "$file"
}

echo "Reverting $ENV_DIR to broken state..."

# 1. Remove pydantic-settings from requirements.txt
if grep "^pydantic-settings" "$ENV_DIR/requirements.txt"; then
    grep -v "^pydantic-settings" "$ENV_DIR/requirements.txt" > "$ENV_DIR/requirements.txt.tmp" && mv "$ENV_DIR/requirements.txt.tmp" "$ENV_DIR/requirements.txt"
fi

# 2. Revert code to use old pydantic for BaseSettings
replace_in_file "$ENV_DIR/main.py" "from pydantic_settings import BaseSettings" "from pydantic import BaseSettings"
replace_in_file "$ENV_DIR/config.py" "from pydantic_settings import BaseSettings" "from pydantic import BaseSettings"

# 3. Change binding address back to 127.0.0.1
replace_in_file "$ENV_DIR/main.py" "host=\"0.0.0.0\"" "host=\"127.0.0.1\""

# 4. Set DB_READY back to False
replace_in_file "$ENV_DIR/config.py" "DB_READY: bool = True" "DB_READY: bool = False"

# 5. Restore broken start.sh (with mkdir that fails)
cat > "$ENV_DIR/start.sh" <<EOF
#!/bin/sh
mkdir /app/logs
exec python3 main.py > /app/logs/app.log 2>&1
EOF

# Ensure permissions
chmod +x "$ENV_DIR/start.sh"

echo "Environment reverted successfully."
