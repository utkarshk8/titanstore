# ===================================
# TitanStore - Development Commands
# ===================================

.DEFAULT_GOAL := help
.PHONY: help

# Load environment variables from .env if it exists
ifneq (,$(wildcard ./.env))
    include .env
    export
endif

# Colors for pretty output
BLUE := \033[0;34m
GREEN := \033[0;32m
YELLOW := \033[0;33m
RED := \033[0;31m
NC := \033[0m

# Docker Compose file location
COMPOSE_FILE := infra/local/docker-compose.local.yml
ENV_FILE := .env

# ===================================
# Setup Commands
# ===================================

.PHONY: setup
setup: check-env build-fast infra-up ## Initial setup (run this first)
	@echo "$(GREEN)✓ Setup complete!$(NC)"
	@echo "$(BLUE)Run 'make admin-dev' to start admin service locally$(NC)"

.PHONY: check-env
check-env: ## Check if .env file exists, create if missing
	@if [ ! -f .env ]; then \
		echo "$(YELLOW)⚠ .env file not found. Creating from template...$(NC)"; \
		echo "POSTGRES_USER=lucifer_morningstar" > .env; \
		echo "POSTGRES_PASSWORD=your_password_here" >> .env; \
		echo "$(GREEN)✓ Created .env file. Please update POSTGRES_PASSWORD!$(NC)"; \
	else \
		echo "$(GREEN)✓ .env file exists$(NC)"; \
	fi

.PHONY: env-set
env-set: ## Set environment variables (usage: make env-set KEY=VALUE)
	@if [ -z "$(KEY)" ] || [ -z "$(VALUE)" ]; then \
		echo "$(RED)✗ Usage: make env-set KEY=YOUR_KEY VALUE=YOUR_VALUE$(NC)"; \
		exit 1; \
	fi
	@grep -q "^$(KEY)=" .env 2>/dev/null && \
		sed -i.bak "s/^$(KEY)=.*/$(KEY)=$(VALUE)/" .env || \
		echo "$(KEY)=$(VALUE)" >> .env
	@echo "$(GREEN)✓ Set $(KEY)=$(VALUE)$(NC)"

.PHONY: env-show
env-show: ## Show current environment variables
	@echo "$(BLUE)Current environment variables:$(NC)"
	@cat .env 2>/dev/null || echo "$(YELLOW)No .env file found$(NC)"

# ===================================
# Infrastructure Commands
# ===================================

.PHONY: infra-up
infra-up: check-env ## Start infrastructure only (postgres, kafka, redis, elasticsearch, zookeeper)
	@echo "$(GREEN)Starting infrastructure...$(NC)"
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) up -d postgres kafka redis zookeeper elasticsearch
	@echo "$(GREEN)✓ Infrastructure started$(NC)"

.PHONY: infra-down
infra-down: ## Stop infrastructure
	@echo "$(YELLOW)Stopping infrastructure...$(NC)"
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) down

.PHONY: infra-clean
infra-clean: ## Stop infrastructure and remove volumes (⚠ destroys data)
	@echo "$(RED)⚠ This will delete all data!$(NC)"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) down -v; \
		echo "$(GREEN)✓ Infrastructure cleaned$(NC)"; \
	fi

.PHONY: infra-logs
infra-logs: ## Show infrastructure logs
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) logs -f postgres kafka redis elasticsearch zookeeper

# ===================================
# Service Commands (Local Development)
# ===================================

.PHONY: admin-dev
admin-dev: ## Run admin-service locally (hot reload enabled)
	@echo "$(GREEN)Starting admin-service locally...$(NC)"
	cd server/admin-service && mvn spring-boot:run

# ===================================
# Docker Commands (Full Stack)
# ===================================

.PHONY: docker-up
docker-up: check-env ## Start all services in Docker (production-like)
	@echo "$(GREEN)Starting full stack in Docker...$(NC)"
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) up --build

.PHONY: docker-up-detached
docker-up-detached: check-env ## Start all services in Docker (background)
	@echo "$(GREEN)Starting full stack in Docker (detached)...$(NC)"
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) up --build -d
	@echo "$(GREEN)✓ Services started. Run 'make docker-logs' to view logs$(NC)"

.PHONY: docker-down
docker-down: ## Stop all Docker services
	@echo "$(YELLOW)Stopping all services...$(NC)"
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) down

.PHONY: docker-restart
docker-restart: docker-down docker-up-detached ## Restart all Docker services

.PHONY: docker-logs
docker-logs: ## Show logs from all services
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) logs -f

.PHONY: docker-logs-admin
docker-logs-admin: ## Show logs from admin-service only
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) logs -f admin-service

# ===================================
# Build Commands
# ===================================

.PHONY: build
build: ## Build all services with Maven
	@echo "$(GREEN)Building all services...$(NC)"
	mvn clean install -f master-pom.xml

.PHONY: build-fast
build-fast: ## Build all services (skip tests)
	@echo "$(GREEN)Fast building all services...$(NC)"
	mvn clean install -DskipTests -f master-pom.xml

.PHONY: clean
clean: ## Clean all build artifacts
	@echo "$(YELLOW)Cleaning build artifacts...$(NC)"
	mvn clean -f master-pom.xml

# ===================================
# Testing Commands
# ===================================

.PHONY: test
test: ## Run all tests
	@echo "$(GREEN)Running tests...$(NC)"
	mvn test -f master-pom.xml

.PHONY: test-admin
test-admin: ## Run admin-service tests only
	@echo "$(GREEN)Running admin-service tests...$(NC)"
	cd server/admin-service && mvn test

# ===================================
# Database Commands
# ===================================

.PHONY: db-connect
db-connect: ## Connect to PostgreSQL CLI
	docker exec -it titanstore-postgres psql -U $(POSTGRES_USER) -d software_downloads

.PHONY: db-reset
db-reset: ## Reset database (⚠ destroys data)
	@echo "$(RED)⚠ This will delete all database data!$(NC)"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		docker exec titanstore-postgres psql -U $(POSTGRES_USER) -c "DROP DATABASE IF EXISTS software_downloads;"; \
		docker exec titanstore-postgres psql -U $(POSTGRES_USER) -c "CREATE DATABASE software_downloads;"; \
		echo "$(GREEN)✓ Database reset$(NC)"; \
	fi

.PHONY: db-backup
db-backup: ## Backup database to file
	@echo "$(GREEN)Backing up database...$(NC)"
	docker exec titanstore-postgres pg_dump -U $(POSTGRES_USER) software_downloads > backup_$(shell date +%Y%m%d_%H%M%S).sql
	@echo "$(GREEN)✓ Database backed up$(NC)"

# ===================================
# Health Check Commands
# ===================================

.PHONY: health
health: ## Check health of all running services
	@echo "$(BLUE)Checking service health...$(NC)"
	@echo "$(YELLOW)Admin Service:$(NC)"
	@curl -s http://localhost:8080/actuator/health | jq . 2>/dev/null || echo "  $(RED)✗ Not running$(NC)"
	@echo ""

.PHONY: health-infra
health-infra: ## Check infrastructure health
	@echo "$(BLUE)Infrastructure Status:$(NC)"
	@docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) ps postgres kafka redis elasticsearch

# ===================================
# Utility Commands
# ===================================

.PHONY: ps
ps: ## Show running containers
	docker compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) ps

.PHONY: stats
stats: ## Show container resource usage
	docker stats --no-stream

# ===================================
# Help Command
# ===================================

help: ## Show this help message
	@echo "$(BLUE)╔═══════════════════════════════════════════════════════════╗$(NC)"
	@echo "$(BLUE)║        TitanStore - Development Commands                  ║$(NC)"
	@echo "$(BLUE)╚═══════════════════════════════════════════════════════════╝$(NC)"
	@echo ""
	@echo "$(GREEN)First time setup:$(NC)"
	@echo "  make setup          - Run this first to initialize everything"
	@echo ""
	@echo "$(GREEN)Available commands:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-18s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "$(YELLOW)Examples:$(NC)"
	@echo "  make setup                     - Initial setup"
	@echo "  make infra-up                  - Start databases"
	@echo "  make admin-dev                 - Run admin service locally"
	@echo "  make docker-up                 - Start everything in Docker"
	@echo "  make env-set KEY=FOO VALUE=bar - Set environment variable"
	@echo ""