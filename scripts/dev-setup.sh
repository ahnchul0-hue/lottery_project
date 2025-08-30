#!/bin/bash
# 🚀 Development Environment Setup Script
# Unified setup for both Lottery_2509 and Lottery_2510 systems

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# System paths
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
LOTTERY_2509_DIR="$PROJECT_DIR/Lottery_2509"
LOTTERY_2510_DIR="$PROJECT_DIR/Lottery_2510"

# Logging function
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')] $1${NC}"
}

log_warn() {
    echo -e "${YELLOW}[$(date +'%Y-%m-%d %H:%M:%S')] WARNING: $1${NC}"
}

log_error() {
    echo -e "${RED}[$(date +'%Y-%m-%d %H:%M:%S')] ERROR: $1${NC}"
}

log_info() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')] INFO: $1${NC}"
}

# Header
echo -e "${GREEN}"
echo "🎯 Lottery Prediction Systems - Development Setup"
echo "=================================================="
echo -e "${NC}"

# Check prerequisites
check_prerequisites() {
    log "🔍 Checking prerequisites..."
    
    # Check Python
    if ! command -v python &> /dev/null; then
        log_error "Python is not installed"
        exit 1
    fi
    
    PYTHON_VERSION=$(python -c 'import sys; print(".".join(map(str, sys.version_info[:2])))')
    log_info "Python version: $PYTHON_VERSION"
    
    # Check pip
    if ! command -v pip &> /dev/null; then
        log_error "pip is not installed"
        exit 1
    fi
    
    # Check Docker (optional)
    if command -v docker &> /dev/null; then
        log_info "Docker available: $(docker --version)"
    else
        log_warn "Docker not found - Docker features will be unavailable"
    fi
    
    # Check Docker Compose (optional)
    if command -v docker-compose &> /dev/null; then
        log_info "Docker Compose available: $(docker-compose --version)"
    else
        log_warn "Docker Compose not found - Container orchestration unavailable"
    fi
    
    log "✅ Prerequisites check complete"
}

# Setup Python virtual environment
setup_venv() {
    local system_dir=$1
    local system_name=$2
    
    log "🐍 Setting up Python virtual environment for $system_name..."
    
    cd "$system_dir"
    
    # Create venv if it doesn't exist
    if [ ! -d "venv" ]; then
        python -m venv venv
        log_info "Created virtual environment for $system_name"
    fi
    
    # Activate virtual environment
    source venv/bin/activate
    
    # Upgrade pip
    pip install --upgrade pip
    
    # Install dependencies
    if [ -f "requirements.txt" ]; then
        log_info "Installing dependencies from requirements.txt..."
        pip install -r requirements.txt
    fi
    
    # Install dev dependencies if available
    if [ -f "requirements-dev.txt" ]; then
        log_info "Installing dev dependencies..."
        pip install -r requirements-dev.txt
    fi
    
    deactivate
    log "✅ $system_name Python environment ready"
}

# Setup Lottery_2509 (Web ML System)
setup_2509() {
    if [ ! -d "$LOTTERY_2509_DIR" ]; then
        log_warn "Lottery_2509 directory not found, skipping..."
        return
    fi
    
    log "📊 Setting up Lottery_2509 (Web ML System)..."
    
    setup_venv "$LOTTERY_2509_DIR" "Lottery_2509"
    
    cd "$LOTTERY_2509_DIR"
    
    # Setup database if migration script exists
    if [ -f "database/migrate.py" ]; then
        log_info "Running database migration..."
        source venv/bin/activate
        python database/migrate.py || log_warn "Database migration failed"
        deactivate
    fi
    
    # Create necessary directories
    mkdir -p logs database/backups
    
    log "✅ Lottery_2509 setup complete"
}

# Setup Lottery_2510 (Hive-Mind AI)
setup_2510() {
    if [ ! -d "$LOTTERY_2510_DIR" ]; then
        log_warn "Lottery_2510 directory not found, skipping..."
        return
    fi
    
    log "🤖 Setting up Lottery_2510 (Hive-Mind AI)..."
    
    setup_venv "$LOTTERY_2510_DIR" "Lottery_2510"
    
    cd "$LOTTERY_2510_DIR"
    
    # Initialize database if script exists
    if [ -f "scripts/init_database.py" ]; then
        log_info "Initializing database..."
        source venv/bin/activate
        python scripts/init_database.py init || log_warn "Database initialization failed"
        deactivate
    fi
    
    # Create necessary directories
    mkdir -p logs data models/pytorch models/sklearn memory/agents memory/sessions
    
    log "✅ Lottery_2510 setup complete"
}

# Setup shared development tools
setup_shared_tools() {
    log "🔧 Setting up shared development tools..."
    
    cd "$PROJECT_DIR"
    
    # Install shared Python tools
    pip install --upgrade \
        black \
        isort \
        flake8 \
        pytest \
        pytest-cov \
        pytest-xdist \
        pytest-mock \
        pytest-asyncio
    
    # Create shared directories
    mkdir -p logs coverage_html
    
    log "✅ Shared development tools ready"
}

# Setup Docker development environment
setup_docker() {
    if ! command -v docker &> /dev/null; then
        log_warn "Docker not available, skipping Docker setup"
        return
    fi
    
    log "🐳 Setting up Docker development environment..."
    
    # Setup Docker for 2509
    if [ -f "$LOTTERY_2509_DIR/docker-compose.yml" ]; then
        cd "$LOTTERY_2509_DIR"
        log_info "Pulling Docker images for Lottery_2509..."
        docker-compose pull || log_warn "Failed to pull some images for 2509"
    fi
    
    # Setup Docker for 2510
    if [ -f "$LOTTERY_2510_DIR/docker-compose.yml" ]; then
        cd "$LOTTERY_2510_DIR"
        log_info "Pulling Docker images for Lottery_2510..."
        docker-compose pull || log_warn "Failed to pull some images for 2510"
    fi
    
    log "✅ Docker setup complete"
}

# Create development configuration files
create_dev_configs() {
    log "⚙️ Creating development configuration files..."
    
    cd "$PROJECT_DIR"
    
    # Create .env template if it doesn't exist
    if [ ! -f ".env" ]; then
        cat > .env << EOF
# 🔧 Development Environment Configuration
# Copy to .env and customize for your setup

# Environment
ENV=development
DEBUG=true
LOG_LEVEL=DEBUG

# Shared settings
TZ=Asia/Seoul
PYTHONUNBUFFERED=1

# Database settings
DATABASE_URL_2509=sqlite:///./Lottery_2509/database/lottery.db
DATABASE_URL_2510=sqlite:///./Lottery_2510/data/lottery_hive.db

# API settings
API_HOST=0.0.0.0
API_PORT_2509=8000
API_PORT_2510=8001

# Redis settings (for 2510)
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_DB=0

# ML settings
MODEL_PATH_2509=./Lottery_2509/ml_models/
MODEL_PATH_2510=./Lottery_2510/models/

# Docker settings
COMPOSE_PROJECT_NAME=lottery_dev
DOCKER_BUILDKIT=1
COMPOSE_DOCKER_CLI_BUILD=1
EOF
        log_info "Created .env template"
    fi
    
    log "✅ Configuration files ready"
}

# Verify installation
verify_installation() {
    log "🔍 Verifying installation..."
    
    # Check 2509
    if [ -d "$LOTTERY_2509_DIR/venv" ]; then
        cd "$LOTTERY_2509_DIR"
        source venv/bin/activate
        python -c "import fastapi, uvicorn; print('✅ Lottery_2509 core dependencies OK')" || log_error "Lottery_2509 dependencies failed"
        deactivate
    fi
    
    # Check 2510
    if [ -d "$LOTTERY_2510_DIR/venv" ]; then
        cd "$LOTTERY_2510_DIR"
        source venv/bin/activate
        python -c "import torch, fastapi; print('✅ Lottery_2510 core dependencies OK')" || log_error "Lottery_2510 dependencies failed"
        deactivate
    fi
    
    # Check shared tools
    cd "$PROJECT_DIR"
    pytest --version &> /dev/null && log_info "✅ pytest available"
    black --version &> /dev/null && log_info "✅ black available"
    
    log "✅ Verification complete"
}

# Main execution
main() {
    log "🚀 Starting development environment setup..."
    
    check_prerequisites
    create_dev_configs
    setup_shared_tools
    setup_2509
    setup_2510
    setup_docker
    verify_installation
    
    echo -e "${GREEN}"
    echo "🎉 Development Environment Setup Complete!"
    echo "=========================================="
    echo ""
    echo "Next steps:"
    echo "1. Review and customize .env file"
    echo "2. Run 'make status' to check systems"
    echo "3. Run 'make serve' to start development servers"
    echo "4. Run 'make test' to run test suites"
    echo ""
    echo "Available commands:"
    echo "• make help          - Show all available commands"
    echo "• make serve-2509    - Start web ML system"  
    echo "• make serve-2510    - Start hive-mind AI system"
    echo "• make docker-up-*   - Start Docker services"
    echo "• make test          - Run all tests"
    echo -e "${NC}"
}

# Run main function
main "$@"