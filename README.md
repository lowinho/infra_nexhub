# Infra — Orquestração de Serviços

## Estrutura
```
infra/
  docker/
    docker-compose.prod.yml     # produção
    docker-compose.staging.yml  # staging
  scripts/
    deploy.sh                   # deploy automatizado
    backup-mongo.sh             # backup do MongoDB
  .env.prod                     # variáveis de produção (não versionar)
  .env.staging                  # variáveis de staging (não versionar)
  Makefile
```

## Primeiros passos

1. Copie o template de variáveis:
```bash
cp .env.prod.example .env.prod
# edite com as credenciais reais
```

2. Suba produção:
```bash
make prod
```

3. Suba staging:
```bash
make staging
```

## Comandos disponíveis
```bash
make help           # lista todos os comandos
make prod           # sobe produção
make prod-down      # para produção
make prod-logs      # logs de produção
make deploy         # deploy com zero downtime
make backup         # backup do MongoDB
make staging        # sobe staging
```

## Ordem de subida

O Docker Compose gerencia automaticamente via `depends_on`:
1. MongoDB (healthcheck)
2. Backend + Journey Service (aguardam o Mongo)
3. Frontend (aguarda o Backend)