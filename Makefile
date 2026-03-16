# ─────────────────────────────────────────────────────────────
# Makefile — orquestração de todos os serviços
# Uso: make <comando>
# ─────────────────────────────────────────────────────────────

.PHONY: help prod prod-down prod-logs prod-restart \
        staging staging-down staging-logs \
        deploy backup clean

## Mostra esta ajuda
help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
	awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}'

# ── Produção ──────────────────────────────────────────────
prod: ## Sobe todos os serviços em produção
	docker compose -f docker/docker-compose.prod.yml --env-file .env.prod up -d --build

prod-down: ## Para todos os serviços de produção
	docker compose -f docker/docker-compose.prod.yml down

prod-logs: ## Exibe logs de produção
	docker compose -f docker/docker-compose.prod.yml logs -f

prod-restart: ## Reinicia todos os serviços de produção
	docker compose -f docker/docker-compose.prod.yml restart

# ── Staging ───────────────────────────────────────────────
staging: ## Sobe todos os serviços em staging
	docker compose -f docker/docker-compose.staging.yml --env-file .env.staging up -d --build

staging-down: ## Para todos os serviços de staging
	docker compose -f docker/docker-compose.staging.yml down

staging-logs: ## Exibe logs de staging
	docker compose -f docker/docker-compose.staging.yml logs -f

# ── Deploy ────────────────────────────────────────────────
deploy: ## Deploy em produção com zero downtime
	bash scripts/deploy.sh prod

deploy-staging: ## Deploy em staging
	bash scripts/deploy.sh staging

# ── Backup ────────────────────────────────────────────────
backup: ## Faz backup do MongoDB de produção
	MONGO_PASSWORD=$$(grep MONGO_PASSWORD .env.prod | cut -d= -f2) \
	bash scripts/backup-mongo.sh prod_mongo

# ── Utilitários ───────────────────────────────────────────
clean: ## Remove imagens e volumes não utilizados
	docker image prune -f
	docker volume prune -f
	@echo "✅ Ambiente limpo"