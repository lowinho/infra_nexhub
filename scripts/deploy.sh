#!/bin/bash
set -e

ENV=${1:-prod}
COMPOSE_FILE="docker/docker-compose.${ENV}.yml"
ENV_FILE=".env.${ENV}"

echo "🚀 Iniciando deploy — ambiente: ${ENV}"

if [ ! -f "$ENV_FILE" ]; then
  echo "❌ Arquivo ${ENV_FILE} não encontrado."
  exit 1
fi

echo "📦 Fazendo build e subindo containers..."
docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" pull --ignore-pull-failures || true
docker compose -f "$COMPOSE_FILE" --env-file "$ENV_FILE" up -d --build --remove-orphans

echo "🧹 Removendo imagens antigas..."
docker image prune -f

echo "✅ Deploy concluído — ambiente: ${ENV}"