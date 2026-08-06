#!/bin/bash

# Define a pasta onde o próprio script está rodando como base
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# BLINDAGEM: Cria as pastas automaticamente se elas não existirem no PC do recrutador
mkdir -p "$BASE_DIR/logs"

# Carrega as credenciais guardadas no .env
if [ -f "$BASE_DIR/.env" ]; then
    source "$BASE_DIR/.env"
else
    echo "Erro: Arquivo .env não encontrado! Crie o arquivo baseado no README." >> "$BASE_DIR/logs/relatorio.txt" 2>&1
    exit 1
fi

echo "--- Iniciando Backup em $(date) ---" >> "$BASE_DIR/logs/relatorio.txt" 2>&1

# Executa o pg_dump salvando de forma organizada
PGPASSWORD="$DB_PASSWORD" pg_dump -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" -F c -b -v -f "$BASE_DIR/logs/backup_$(date +%Y%m%d).bak" >> "$BASE_DIR/logs/relatorio.txt" 2>&1

if [ $? -eq 0 ]; then
    echo "Backup Concluído com Sucesso!" >> "$BASE_DIR/logs/relatorio.txt" 2>&1
else
    echo "Erro ao realizar o backup!" >> "$BASE_DIR/logs/relatorio.txt" 2>&1
fi
