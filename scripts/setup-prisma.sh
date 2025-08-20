#!/bin/bash

# Script final para configurar Prisma no NixOS
# Resolve completamente o problema de binários

echo "🔧 Configurando Prisma para NixOS (Solução Completa)..."

# Configurar variáveis de ambiente
export PRISMA_CLI_BINARY_TARGETS="linux-musl"
export PRISMA_CACHE_DIR="~/.cache/prisma"
export NODE_ENV="development"

# Criar diretório de cache
mkdir -p ~/.cache/prisma

# Verificar se já existe estrutura do Prisma
if [ ! -d "prisma" ]; then
    echo "📦 Criando estrutura inicial do Prisma..."
    mkdir -p prisma
    
    # Criar schema.prisma com configuração correta
    cat > prisma/schema.prisma << 'EOF'
generator client {
  provider      = "prisma-client-js"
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
}
EOF
    
    echo "✅ Estrutura do Prisma criada!"
else
    echo "📁 Estrutura do Prisma já existe"
fi

# Gerar cliente Prisma
echo "🔨 Gerando cliente Prisma..."
export PRISMA_CLI_BINARY_TARGETS="linux-musl"
npx prisma generate

if [ $? -eq 0 ]; then
    echo "✅ Cliente Prisma gerado com sucesso!"
else
    echo "⚠️  Tentando método alternativo..."
    export PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING=1
    npx prisma generate
    
    if [ $? -eq 0 ]; then
        echo "✅ Cliente Prisma gerado com sucesso (método alternativo)!"
    else
        echo "❌ Falha na geração do cliente"
        exit 1
    fi
fi

echo ""
echo "🎉 Prisma configurado com sucesso no NixOS!"
echo ""
echo "📝 Próximos passos:"
echo "  1. Configure DATABASE_URL no arquivo .env:"
echo "     DATABASE_URL=\"postgresql://user:password@localhost:5432/database\""
echo "  2. Execute: npx prisma db push"
echo "  3. Execute: npx prisma studio (opcional)"
echo ""
echo "💡 Comandos úteis:"
echo "  - npx prisma generate: Regenerar cliente"
echo "  - npx prisma db push: Sincronizar schema"
echo "  - npx prisma studio: Interface visual"
echo "  - npx prisma migrate dev: Criar migrações"
