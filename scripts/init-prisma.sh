#!/bin/bash

# Script para inicializar Prisma no NixOS
# Este script configura as variáveis de ambiente necessárias

echo "🔧 Configurando Prisma para NixOS..."

# Configurar variáveis de ambiente para Prisma
export PRISMA_CLI_BINARY_TARGETS="linux-musl"
export PRISMA_CACHE_DIR="~/.cache/prisma"
export NODE_ENV="development"

# Criar diretório de cache se não existir
mkdir -p ~/.cache/prisma

# Forçar o download dos binários corretos
echo "📥 Baixando binários do Prisma para linux-musl..."
npx prisma generate --schema=./prisma/schema.prisma 2>/dev/null || true

echo "📦 Inicializando Prisma..."
npx prisma init

echo "✅ Prisma inicializado com sucesso!"
echo "📝 Próximos passos:"
echo "  1. Configure seu banco de dados no arquivo .env"
echo "  2. Execute: npx prisma generate"
echo "  3. Execute: npx prisma db push"
