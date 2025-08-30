# 🎯 Unified Lottery Prediction Systems - Development Workflow
# Cross-system task management for both Lottery_2509 and Lottery_2510

# Default target
.DEFAULT_GOAL := help

# System detection
LOTTERY_2509_DIR := Lottery_2509
LOTTERY_2510_DIR := Lottery_2510

# Colors for output
GREEN := \033[0;32m
YELLOW := \033[1;33m
RED := \033[0;31m
NC := \033[0m

# Helper function to check if directory exists
dir_exists = $(shell test -d $(1) && echo "yes" || echo "no")

##@ Development Workflow

.PHONY: help
help: ## 📖 Show available commands
	@echo "🎯 Lottery Prediction Systems - Unified Development Workflow"
	@echo "=================================================================="
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z_0-9-]+:.*?##/ { printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

##@ System Management

.PHONY: status
status: ## 📊 Check status of both systems
	@echo "${GREEN}📊 System Status Check${NC}"
	@echo "================================"
	@if [ "$(call dir_exists,$(LOTTERY_2509_DIR))" = "yes" ]; then \
		echo "✅ Lottery_2509: Web-based ML system - Available"; \
		cd $(LOTTERY_2509_DIR) && echo "   - Python: $$(python -c 'import sys; print(sys.version.split()[0])' 2>/dev/null || echo 'Not available')"; \
		cd $(LOTTERY_2509_DIR) && echo "   - Dependencies: $$(test -f requirements.txt && echo 'Found' || echo 'Missing')"; \
		cd $(LOTTERY_2509_DIR) && echo "   - Docker: $$(test -f docker-compose.yml && echo 'Configured' || echo 'Missing')"; \
	else \
		echo "❌ Lottery_2509: Not found"; \
	fi
	@echo ""
	@if [ "$(call dir_exists,$(LOTTERY_2510_DIR))" = "yes" ]; then \
		echo "✅ Lottery_2510: Hive-Mind AI system - Available"; \
		cd $(LOTTERY_2510_DIR) && echo "   - Python: $$(python -c 'import sys; print(sys.version.split()[0])' 2>/dev/null || echo 'Not available')"; \
		cd $(LOTTERY_2510_DIR) && echo "   - Dependencies: $$(test -f requirements.txt && echo 'Found' || echo 'Missing')"; \
		cd $(LOTTERY_2510_DIR) && echo "   - Docker: $$(test -f docker-compose.yml && echo 'Configured' || echo 'Missing')"; \
	else \
		echo "❌ Lottery_2510: Not found"; \
	fi

##@ Environment Setup

.PHONY: setup
setup: setup-2509 setup-2510 ## 🚀 Setup both systems
	@echo "${GREEN}🚀 Both systems setup complete${NC}"

.PHONY: setup-2509
setup-2509: ## 🏗️ Setup Lottery_2509 (Web ML system)
	@echo "${GREEN}🏗️ Setting up Lottery_2509...${NC}"
	@if [ "$(call dir_exists,$(LOTTERY_2509_DIR))" = "yes" ]; then \
		cd $(LOTTERY_2509_DIR) && \
		echo "📦 Installing Python dependencies..." && \
		python -m pip install --upgrade pip && \
		python -m pip install -r requirements.txt && \
		echo "🗄️ Setting up database..." && \
		test -f database/migrate.py && python database/migrate.py || echo "Migration script not found" && \
		echo "✅ Lottery_2509 setup complete"; \
	else \
		echo "${RED}❌ Lottery_2509 directory not found${NC}"; \
	fi

.PHONY: setup-2510
setup-2510: ## 🤖 Setup Lottery_2510 (Hive-Mind AI)
	@echo "${GREEN}🤖 Setting up Lottery_2510...${NC}"
	@if [ "$(call dir_exists,$(LOTTERY_2510_DIR))" = "yes" ]; then \
		cd $(LOTTERY_2510_DIR) && \
		echo "📦 Installing Python dependencies..." && \
		python -m pip install --upgrade pip && \
		python -m pip install -r requirements.txt && \
		echo "🗄️ Initializing database..." && \
		test -f scripts/init_database.py && python scripts/init_database.py init || echo "Init script not found" && \
		echo "✅ Lottery_2510 setup complete"; \
	else \
		echo "${RED}❌ Lottery_2510 directory not found${NC}"; \
	fi

##@ Testing

.PHONY: test
test: test-2509 test-2510 ## 🧪 Run tests for both systems
	@echo "${GREEN}🧪 All tests completed${NC}"

.PHONY: test-2509
test-2509: ## 📊 Test Lottery_2509
	@echo "${GREEN}📊 Testing Lottery_2509...${NC}"
	@if [ "$(call dir_exists,$(LOTTERY_2509_DIR))" = "yes" ]; then \
		cd $(LOTTERY_2509_DIR) && \
		python -m pytest tests/ -v --tb=short || echo "${YELLOW}⚠️ Tests not found or failed${NC}"; \
	fi

.PHONY: test-2510
test-2510: ## 🤖 Test Lottery_2510
	@echo "${GREEN}🤖 Testing Lottery_2510...${NC}"
	@if [ "$(call dir_exists,$(LOTTERY_2510_DIR))" = "yes" ]; then \
		cd $(LOTTERY_2510_DIR) && \
		python -m pytest tests/ -v --tb=short || echo "${YELLOW}⚠️ Tests not found or failed${NC}"; \
	fi

##@ Development Server

.PHONY: serve
serve: ## 🌐 Start development servers (choose system)
	@echo "${YELLOW}Choose system to serve:${NC}"
	@echo "1. make serve-2509  - Web ML system (FastAPI)"
	@echo "2. make serve-2510  - Hive-Mind AI system"
	@echo "3. make serve-both  - Both systems"

.PHONY: serve-2509
serve-2509: ## 🌐 Start Lottery_2509 development server
	@echo "${GREEN}🌐 Starting Lottery_2509 server...${NC}"
	@cd $(LOTTERY_2509_DIR) && uvicorn main:app --reload --host 0.0.0.0 --port 8000

.PHONY: serve-2510
serve-2510: ## 🤖 Start Lottery_2510 development server  
	@echo "${GREEN}🤖 Starting Lottery_2510 server...${NC}"
	@cd $(LOTTERY_2510_DIR) && python scripts/startup.py server --env development

.PHONY: serve-both
serve-both: ## 🌐🤖 Start both systems (different ports)
	@echo "${GREEN}🌐🤖 Starting both systems...${NC}"
	@echo "Lottery_2509 → http://localhost:8000"
	@echo "Lottery_2510 → http://localhost:8001"
	@cd $(LOTTERY_2509_DIR) && uvicorn main:app --reload --host 0.0.0.0 --port 8000 &
	@cd $(LOTTERY_2510_DIR) && python scripts/startup.py server --env development

##@ Docker Operations

.PHONY: docker-up
docker-up: ## 🐳 Start Docker services
	@echo "${YELLOW}Choose system:${NC}"
	@echo "1. make docker-up-2509   - Start Lottery_2509 Docker services"
	@echo "2. make docker-up-2510   - Start Lottery_2510 Docker services"

.PHONY: docker-up-2509
docker-up-2509: ## 🐳 Start Lottery_2509 Docker services
	@echo "${GREEN}🐳 Starting Lottery_2509 Docker services...${NC}"
	@cd $(LOTTERY_2509_DIR) && docker-compose up -d
	@echo "📊 Services: http://localhost:8000 (API), http://localhost:80 (Frontend)"

.PHONY: docker-up-2510  
docker-up-2510: ## 🐳 Start Lottery_2510 Docker services
	@echo "${GREEN}🐳 Starting Lottery_2510 Docker services...${NC}"
	@cd $(LOTTERY_2510_DIR) && docker-compose up -d
	@echo "🤖 Services: http://localhost:8001 (API), http://localhost:3002 (Grafana)"

.PHONY: docker-down
docker-down: ## 🛑 Stop all Docker services
	@echo "${GREEN}🛑 Stopping Docker services...${NC}"
	@if [ "$(call dir_exists,$(LOTTERY_2509_DIR))" = "yes" ]; then \
		cd $(LOTTERY_2509_DIR) && docker-compose down; \
	fi
	@if [ "$(call dir_exists,$(LOTTERY_2510_DIR))" = "yes" ]; then \
		cd $(LOTTERY_2510_DIR) && docker-compose down; \
	fi

.PHONY: docker-logs
docker-logs: ## 📋 View Docker logs
	@echo "${YELLOW}Choose system for logs:${NC}"
	@echo "1. make docker-logs-2509"  
	@echo "2. make docker-logs-2510"

.PHONY: docker-logs-2509
docker-logs-2509: ## 📋 View Lottery_2509 Docker logs
	@cd $(LOTTERY_2509_DIR) && docker-compose logs -f

.PHONY: docker-logs-2510
docker-logs-2510: ## 📋 View Lottery_2510 Docker logs  
	@cd $(LOTTERY_2510_DIR) && docker-compose logs -f

##@ Maintenance

.PHONY: clean
clean: ## 🧹 Clean build artifacts and cache
	@echo "${GREEN}🧹 Cleaning build artifacts...${NC}"
	@find . -type f -name "*.pyc" -delete
	@find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	@find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	@find . -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	@echo "✅ Cleanup complete"

.PHONY: reset
reset: clean docker-down ## 🔄 Reset both systems (clean + stop Docker)
	@echo "${GREEN}🔄 Systems reset complete${NC}"

.PHONY: health
health: ## 🔍 Check system health
	@echo "${GREEN}🔍 Health Check${NC}"
	@echo "================================"
	@echo "Lottery_2509 API: $$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8000/docs || echo 'offline')"
	@echo "Lottery_2510 API: $$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8001/api/monitoring/health || echo 'offline')"
	@echo "Docker Services:"
	@docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep -E "(lottery|hive)" || echo "No services running"

##@ Quick Actions

.PHONY: deps
deps: ## 📦 Update dependencies for both systems
	@echo "${GREEN}📦 Updating dependencies...${NC}"
	@cd $(LOTTERY_2509_DIR) && pip install --upgrade -r requirements.txt
	@cd $(LOTTERY_2510_DIR) && pip install --upgrade -r requirements.txt

.PHONY: format
format: ## ✨ Format code in both systems
	@echo "${GREEN}✨ Formatting code...${NC}"
	@cd $(LOTTERY_2509_DIR) && python -m black . --extend-exclude="venv|ml_env" 2>/dev/null || echo "black not installed"
	@cd $(LOTTERY_2510_DIR) && python -m black . --extend-exclude="venv" 2>/dev/null || echo "black not installed"

.PHONY: info
info: ## ℹ️ Show system information
	@echo "${GREEN}ℹ️ System Information${NC}"
	@echo "================================"
	@echo "Working Directory: $$(pwd)"
	@echo "Python Version: $$(python --version)"
	@echo "Docker Version: $$(docker --version 2>/dev/null || echo 'Not installed')"
	@echo "Docker Compose: $$(docker-compose --version 2>/dev/null || echo 'Not installed')"
	@echo ""
	@echo "📁 Project Structure:"
	@tree -L 2 -I 'venv|ml_env|__pycache__|*.pyc' || ls -la

##@ Documentation

.PHONY: docs
docs: ## 📚 Generate documentation
	@echo "${GREEN}📚 Documentation available:${NC}"
	@echo "• Project Overview: ./CLAUDE.md"
	@echo "• Lottery_2509 Guide: ./$(LOTTERY_2509_DIR)/README.md"  
	@echo "• Lottery_2510 Guide: ./$(LOTTERY_2510_DIR)/README.md"
	@echo "• API Docs (when running):"
	@echo "  - 2509: http://localhost:8000/docs"
	@echo "  - 2510: http://localhost:8001/docs"