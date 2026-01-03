# Arquitetura do Projeto DevOps

## Visão Geral

Este projeto demonstra uma pipeline completa de DevOps com:
- Aplicação Flask containerizada
- Infraestrutura como código (Terraform)
- CI/CD automatizado (GitHub Actions)
- Monitoramento (Prometheus + Grafana)
- Segurança integrada

## Componentes

### 1. Aplicação (Flask)
- **Arquivo**: `app.py`
- **Funcionalidade**: API REST simples com endpoints para usuários
- **Métricas**: Integração com Prometheus via `prometheus-flask-exporter`
- **Health Check**: Endpoint `/health` para verificação de saúde

### 2. Containerização (Docker)
- **Dockerfile**: Imagem Python otimizada
- **docker-compose.yml**: Orquestração local com Prometheus e Grafana
- **Health Check**: Verificação automática de saúde do container

### 3. Infraestrutura (Terraform)
- **VPC**: Rede isolada na AWS
- **Auto Scaling Group**: Escalabilidade automática
- **Application Load Balancer**: Distribuição de carga
- **Security Groups**: Controle de acesso

### 4. CI/CD (GitHub Actions)
- **Testes**: Execução automática de testes unitários
- **Build**: Construção e push de imagens Docker
- **Security**: Scan de vulnerabilidades
- **Deploy**: Deploy automatizado por ambiente

### 5. Monitoramento
- **Prometheus**: Coleta de métricas
- **Grafana**: Visualização e dashboards
- **Alertas**: Notificações automáticas

## Fluxo de Deploy

```
Commit → Tests → Build → Security Scan → Deploy Staging → Deploy Production
```

## Ambientes

### Desenvolvimento
```bash
make run
```

### Staging
- Deploy automático na branch `develop`
- Ambiente de testes

### Produção
- Deploy automático na branch `main`
- Infraestrutura completa na AWS

## Métricas Monitoradas

- **Request Rate**: Requisições por segundo
- **Response Time**: Tempo de resposta
- **Error Rate**: Taxa de erro
- **System Metrics**: CPU, memória, disco

## Segurança

- Scan de vulnerabilidades no código
- Scan de imagens Docker
- Secrets management
- Network security groups
- HTTPS/TLS