#!/bin/bash

# Script alternativo para Prisma no NixOS
# Força o uso de binários musl que são compatíveis

echo "🔧 Configurando Prisma para NixOS (Método Alternativo)..."

# Configurar variáveis de ambiente
export PRISMA_CLI_BINARY_TARGETS="linux-musl"
export PRISMA_CACHE_DIR="~/.cache/prisma"
export NODE_ENV="development"

# Criar diretório de cache
mkdir -p ~/.cache/prisma

# Método 1: Tentar inicializar diretamente
echo "📦 Tentando inicializar Prisma..."
if npx prisma init; then
    echo "✅ Prisma inicializado com sucesso!"
else
    echo "⚠️  Primeira tentativa falhou, tentando método alternativo..."
    
    # Método 2: Forçar download de binários musl
    echo "📥 Forçando download de binários musl..."
    PRISMA_CLI_BINARY_TARGETS="linux-musl" npx prisma init
    
    if [ $? -eq 0 ]; then
        echo "✅ Prisma inicializado com sucesso!"
    else
        echo "❌ Falha na inicialização. Tentando método manual..."
        
        # Método 3: Criar estrutura manual
        mkdir -p prisma
        echo 'generator client {
  provider = "prisma-client-js"
  binaryTargets = ["linux-musl"]
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// Seus modelos aqui
model User {
  id    Int     @id @default(autoincrement())
  email String  @unique
  name  String?
}' > prisma/schema.prisma
        
        echo "📝 Arquivo schema.prisma criado manualmente"
        echo "✅ Estrutura básica do Prisma criada!"
    fi
fi

echo ""
echo "📝 Próximos passos:"
echo "  1. Configure DATABASE_URL no arquivo .env"
echo "  2. Execute: npx prisma generate"
echo "  3. Execute: npx prisma db push"
echo ""
echo "💡 Se ainda houver problemas, tente:"
echo "   export PRISMA_CLI_BINARY_TARGETS='linux-musl'"
echo "   npx prisma generate"
