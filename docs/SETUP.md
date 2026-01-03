# Setup do Projeto

## Pré-requisitos

- Docker e Docker Compose
- Python 3.11+
- Terraform (opcional, para AWS)
- AWS CLI (opcional, para deploy)

## Setup Local

### 1. Clone e instale dependências
```bash
git clone <repo-url>
cd projeto002
pip install -r requirements.txt
```

### 2. Execute testes
```bash
make test
```

### 3. Suba ambiente local
```bash
make run
```

### 4. Acesse aplicações
- **App**: http://localhost:5000
- **Grafana**: http://localhost:3000 (admin/admin)
- **Prometheus**: http://localhost:9090

## Deploy AWS

### 1. Configure credenciais AWS
```bash
aws configure
```

### 2. Deploy infraestrutura
```bash
make deploy-infra
```

## Comandos Úteis

```bash
make help          # Lista todos comandos
make build         # Build da aplicação
make test          # Executa testes
make run           # Sobe ambiente local
make logs          # Mostra logs
make clean         # Limpa containers
make security-scan # Scan de segurança
```

## Variáveis de Ambiente

Crie arquivo `.env`:
```
AWS_REGION=us-east-1
PROJECT_NAME=devops-project
DOCKER_REGISTRY=ghcr.io
```

## Troubleshooting

### Porta em uso
```bash
make stop
make clean
```

### Problemas com Docker
```bash
docker system prune -f
```

### Logs da aplicação
```bash
make logs
```