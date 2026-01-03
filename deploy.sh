#!/bin/bash

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}🚀 Iniciando deploy do projeto DevOps${NC}"

# Verificar dependências
command -v docker >/dev/null 2>&1 || { echo -e "${RED}❌ Docker não encontrado${NC}"; exit 1; }
command -v docker-compose >/dev/null 2>&1 || { echo -e "${RED}❌ Docker Compose não encontrado${NC}"; exit 1; }

# Build da aplicação
echo -e "${YELLOW}📦 Building aplicação...${NC}"
docker build -t flask-app:latest .

# Executar testes
echo -e "${YELLOW}🧪 Executando testes...${NC}"
python -m pytest test_app.py -v

# Subir ambiente de desenvolvimento
echo -e "${YELLOW}🔧 Subindo ambiente de desenvolvimento...${NC}"
docker-compose up -d

# Aguardar aplicação ficar pronta
echo -e "${YELLOW}⏳ Aguardando aplicação...${NC}"
sleep 10

# Health check
if curl -f http://localhost:5000/health > /dev/null 2>&1; then
    echo -e "${GREEN}✅ Aplicação rodando em http://localhost:5000${NC}"
    echo -e "${GREEN}📊 Grafana disponível em http://localhost:3000 (admin/admin)${NC}"
    echo -e "${GREEN}📈 Prometheus disponível em http://localhost:9090${NC}"
else
    echo -e "${RED}❌ Falha no health check${NC}"
    docker-compose logs
    exit 1
fi

echo -e "${GREEN}🎉 Deploy concluído com sucesso!${NC}"