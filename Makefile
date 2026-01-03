.PHONY: help build test run deploy clean

help: ## Mostra esta ajuda
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

build: ## Build da aplicação
	docker build -t flask-app .

test: ## Executa testes
	python -m pytest test_app.py -v

run: ## Executa aplicação localmente
	docker-compose up --build

run-bg: ## Executa aplicação em background
	docker-compose up -d --build

stop: ## Para aplicação
	docker-compose down

logs: ## Mostra logs
	docker-compose logs -f

deploy-infra: ## Deploy da infraestrutura
	cd terraform && terraform init && terraform apply

destroy-infra: ## Destroi infraestrutura
	cd terraform && terraform destroy

security-scan: ## Executa scan de segurança
	docker run --rm -v $(PWD):/app aquasec/trivy fs /app

clean: ## Limpa containers e imagens
	docker-compose down -v
	docker system prune -f

install: ## Instala dependências
	pip install -r requirements.txt