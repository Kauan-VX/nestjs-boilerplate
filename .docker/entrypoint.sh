#!/bin/bash

set -e

echo "🚀 Iniciando aplicação NestJS com Prisma..."

# Função para aguardar o PostgreSQL
wait_for_postgres() {
    echo "⏳ Aguardando PostgreSQL ficar disponível..."
    
    max_attempts=30
    attempt=1
    
    while [ $attempt -le $max_attempts ]; do
        if nc -z tribu3a-db 5432; then
            echo "✅ PostgreSQL está pronto!"
            return 0
        fi
        
        echo "Tentativa $attempt/$max_attempts - Aguardando PostgreSQL..."
        sleep 2
        attempt=$((attempt + 1))
    done
    
    echo "❌ Timeout: PostgreSQL não ficou disponível após $max_attempts tentativas"
    exit 1
}

# Aguarda PostgreSQL estar pronto
wait_for_postgres

# Verifica se node_modules existe
if [ ! -d "node_modules" ]; then
    echo "📦 Instalando dependências..."
    npm ci
else
    echo "✅ node_modules já existe"
fi

# Gera o cliente Prisma
echo "🔧 Gerando cliente Prisma..."
npx prisma generate

# Executa migrações/push do banco
echo "🗄️ Configurando banco de dados..."
if [ "$NODE_ENV" = "production" ]; then
    npx prisma migrate deploy
else
    npx prisma db push --accept-data-loss
fi

echo "🎯 Iniciando aplicação em modo desenvolvimento com hot-reload..."

# Inicia a aplicação com hot-reload
exec npm run start:dev