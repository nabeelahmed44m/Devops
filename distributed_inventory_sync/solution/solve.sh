#!/bin/bash
# solution/solve.sh
set -e

# Get the project root
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
ENV_DIR="$( dirname "$SCRIPT_DIR" )/environment"

# Helper function for text replacement
replace_in_file() {
    local file=$1
    local search=$2
    local replace=$3
    python3 -c "import sys; content = sys.stdin.read(); sys.stdout.write(content.replace(sys.argv[1], sys.argv[2]))" "$search" "$replace" < "$file" > "$file.tmp" && mv "$file.tmp" "$file"
}

echo "Applying fixes to $ENV_DIR..."

# 1. Add pydantic-settings to requirements.txt (Checking if it's already as a package, not just in comments)
if ! grep "^pydantic-settings" "$ENV_DIR/requirements.txt"; then
    echo "pydantic-settings==2.1.0" >> "$ENV_DIR/requirements.txt"
fi

# 2. Update code to use pydantic_settings for BaseSettings (required in Pydantic v2)
replace_in_file "$ENV_DIR/main.py" "from pydantic import BaseSettings" "from pydantic_settings import BaseSettings"
replace_in_file "$ENV_DIR/config.py" "from pydantic import BaseSettings" "from pydantic_settings import BaseSettings"

# 3. Change binding address in main.py from 127.0.0.1 to 0.0.0.0
replace_in_file "$ENV_DIR/main.py" "host=\"127.0.0.1\"" "host=\"0.0.0.0\""

# 4. Set DB_READY to True in config.py to pass the health check
replace_in_file "$ENV_DIR/config.py" "DB_READY: bool = False" "DB_READY: bool = True"

# 5. Fix start.sh: Remove invalid mkdir and logging (no write permissions in /app for appuser)
cat > "$ENV_DIR/start.sh" <<EOF
#!/bin/sh
exec python3 main.py
EOF

# 6. Ensure start.sh has executable permissions
chmod +x "$ENV_DIR/start.sh"

echo "Solution applied successfully."
