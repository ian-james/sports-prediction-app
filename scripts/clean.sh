#!/bin/bash

# 1. Kill everything and wipe volumes
echo "--- Nuking Stack ---"
docker-compose down -v --remove-orphans

# 2. Fix Linux permissions FIRST
# (This ensures the 'rm' commands below don't fail)
echo "--- Fixing Permissions ---"
sudo chown -R $USER:$USER .

# 3. Remove local artifacts and hidden cache tags
echo "--- Cleaning Artifacts ---"
# Remove virtual envs and node modules
rm -rf backend/.venv
rm -rf frontend/node_modules
rm -rf frontend/.next

# Clear Python/system caches that often carry root permissions
find . -type d -name "__pycache__" -exec rm -rf {} +
find . -name "CACHEDIR.TAG" -delete # <--- This fixes your specific UV error
find . -name ".pytest_cache" -exec rm -rf {} +

# 4. Rebuild from scratch
echo "--- Rebuilding with No Cache ---"
docker-compose build --no-cache

# 5. Start the stack
echo "--- Starting Stack ---"
docker-compose up#!/bin/bash

# 1. Kill everything and wipe volumes
echo "--- Nuking Stack ---"
docker-compose down -v --remove-orphans
# Optional: Clear build cache if things are really stuck
# docker system prune -f

# 2. Fix Linux permissions
echo "--- Fixing Permissions ---"
sudo chown -R $USER:$USER .
# Ensure the .git directory is also owned by you (common for pre-commit issues)
sudo chown -R $USER:$USER .git

# 3. Remove local artifacts
echo "--- Cleaning Artifacts ---"
rm -rf backend/.venv frontend/node_modules frontend/.next

# 4. DEEP CLEAN caches (The 'find' command can sometimes miss hidden dot-folders)
find . -name "CACHEDIR.TAG" -exec rm -f {} +
find . -name "__pycache__" -type d -exec rm -rf {} +

# 5. Reset local UV cache if you have it installed
if command -v uv &> /dev/null; then
    echo "--- Cleaning Local UV Cache ---"
    uv cache clean
fi

# 6. Rebuild and Start
echo "--- Rebuilding & Starting ---"
docker-compose build --no-cache
docker-compose up
