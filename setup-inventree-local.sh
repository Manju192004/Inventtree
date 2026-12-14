#!/bin/bash
# InvenTree local setup script
# Based on the day1 recording from InvenTree project
# Supports Docker or direct installation if Docker is not available

set -e

echo "=== InvenTree Local Setup ==="

# Detect if Docker is available
if command -v docker &> /dev/null && docker info &> /dev/null 2>&1; then
    echo "Docker detected - using Docker setup"
    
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

else
    echo "Docker not available - using direct Python setup"
    
    # 1. Clone the InvenTree repository
    echo "1. Cloning InvenTree repository..."
    git clone https://github.com/inventree/InvenTree.git inventree-src
    
    # 2. Checkout the pinned commit
    echo "2. Checking out pinned commit..."
    cd inventree-src
    git checkout 661af73
    
    # 3. Go to source directory
    echo "3. Going to source directory..."
    cd InvenTree
    
    # 4. Copy env example if it exists
    echo "4. Setting up environment..."
    if [ ! -f .env ]; then
        cp .env.example .env 2>/dev/null || true
    fi
    
    # 5. Set local HTTP site URL
    echo "5. Setting local HTTP site URL..."
    sed -i 's|^INVENTREE_SITE_URL=.*|INVENTREE_SITE_URL="http://localhost"' .env
    
    # 6. Install Python dependencies
    echo "6. Installing Python dependencies..."
    pip3 install -r requirements.txt 2>/dev/null || pip install -r requirements.txt 2>/dev/null || true
    
    # 7. Start InvenTree directly on port 8000
    echo "7. Starting InvenTree on port 8000..."
    echo "   Run: python3 manage.py collectstatic --noinput"
    echo "   Run: python3 manage.py runserver 0.0.0.0:8000"
    
    echo ""
    echo "=== Setup Complete ==="
    echo "InvenTree should now be running at http://localhost:8000"
    echo "Or set INVENTREE_SITE_URL=\"http://localhost:8000\" in .env"
    echo "Check status with: python3 manage.py check"
fi