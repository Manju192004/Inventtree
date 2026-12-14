#!/bin/bash
# InvenTree local setup script
# Based on the day1 recording from InvenTree project

set -e

echo "=== InvenTree Local Setup ==="

# 1. Clone the InvenTree repository
echo "1. Cloning InvenTree repository..."
git clone https://github.com/inventree/InvenTree.git inventree-src

# 2. Checkout the pinned commit
echo "2. Checking out pinned commit..."
cd inventree-src
git checkout 661af73

# 3. Go to container directory
echo "3. Going to container directory..."
cd /workspaces/Learning/inventree-src/contrib/container

# 4. Copy env example
echo "4. Copying env example..."
cp -n .env.example .env 2>/dev/null || true

# 5. Set local HTTP site URL
echo "5. Setting local HTTP site URL..."
sed -i 's|^INVENTREE_SITE_URL=.*|INVENTREE_SITE_URL="http://localhost"' .env

# 6. Start Docker containers
echo "6. Starting Docker containers..."
docker compose up -d

echo ""
echo "=== Setup Complete ==="
echo "InvenTree should now be running at http://localhost"
echo "Check logs with: docker compose logs -f"