# DevOps Pipeline Project

Projeto completo de CI/CD para aplicação web com monitoramento e infraestrutura como código.

## Arquitetura

```
┌─────────────┐    ┌──────────────┐    ┌─────────────┐
│   GitHub    │───▶│ GitHub Actions│───▶│    AWS      │
│ Repository  │    │   Pipeline    │    │ Infrastructure│
└─────────────┘    └──────────────┘    └─────────────┘
                           │
                           ▼
                   ┌──────────────┐
                   │ Monitoring   │
                   │ & Alerting   │
                   └──────────────┘
```

## Componentes

- **App**: API REST em Python Flask
- **Infrastructure**: Terraform (AWS)
- **CI/CD**: GitHub Actions
- **Containers**: Docker
- **Monitoring**: Prometheus + Grafana
- **Security**: Vulnerability scanning

## Quick Start

```bash
# 1. Build da aplicação
docker-compose up --build

# 2. Deploy da infraestrutura
cd terraform
terraform init && terraform apply

# 3. Configurar monitoramento
cd monitoring
docker-compose up -d
```

## Endpoints da API

- `GET /health` - Health check
- `GET /api/users` - Lista usuários
- `POST /api/users` - Cria usuário
- `GET /metrics` - Métricas Prometheus

## Monitoramento

- **Grafana**: http://localhost:3000 (admin/admin)
- **Prometheus**: http://localhost:9090
- **App**: http://localhost:5000