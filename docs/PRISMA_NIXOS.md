# Prisma no NixOS - Guia Completo

## 🚨 Problema

O Prisma no NixOS enfrenta problemas porque:

1. O NixOS é detectado como `linux-nixos` pelo Prisma
2. O Prisma tenta baixar binários específicos para `linux-nixos`
3. Esses binários não existem no repositório oficial do Prisma
4. Resulta em erro 404: `Failed to fetch sha256 checksum`

## ✅ Solução

### Método 1: Script Automático (Recomendado)

```bash
# Execute o script que resolve tudo automaticamente
./scripts/setup-prisma.sh
```

Este script:
- Configura as variáveis de ambiente corretas
- Cria a estrutura do Prisma se não existir
- Gera o cliente com binários compatíveis
- Resolve automaticamente o problema

### Método 2: Configuração Manual

```bash
# 1. Configure as variáveis de ambiente
export PRISMA_CLI_BINARY_TARGETS="linux-musl"
export PRISMA_CACHE_DIR="~/.cache/prisma"

# 2. Inicialize o Prisma
npx prisma init

# 3. Configure o schema.prisma
# Adicione no arquivo prisma/schema.prisma:
generator client {
  provider      = "prisma-client-js"
  binaryTargets = ["linux-musl"]
}

# 4. Gere o cliente
npx prisma generate
```

## 🔧 Configuração do Schema

Seu `prisma/schema.prisma` deve ter:

```prisma
generator client {
  provider      = "prisma-client-js"
  binaryTargets = ["linux-musl"]  // Importante para NixOS
}

datasource db {
  provider = "postgresql"  // ou outro banco
  url      = env("DATABASE_URL")
}

// Seus modelos aqui
model User {
  id    Int     @id @default(autoincrement())
  email String  @unique
  name  String?
}
```

## 📝 Variáveis de Ambiente

Configure estas variáveis no seu ambiente:

```bash
# No shell.nix ou .env
PRISMA_CLI_BINARY_TARGETS="linux-musl"
PRISMA_CACHE_DIR="~/.cache/prisma"
NODE_ENV="development"
```

## 🚀 Comandos Úteis

```bash
# Configurar Prisma para NixOS
./scripts/setup-prisma.sh

# Gerar cliente Prisma
npx prisma generate

# Sincronizar schema com banco
npx prisma db push

# Criar migrações
npx prisma migrate dev

# Abrir interface visual
npx prisma studio

# Resetar banco
npx prisma migrate reset
```

## 🐛 Troubleshooting

### Erro: "Unknown binaryTarget native"

**Solução**: Use apenas `linux-musl` no `binaryTargets`:

```prisma
generator client {
  provider      = "prisma-client-js"
  binaryTargets = ["linux-musl"]  // Não use "native"
}
```

### Erro: "Failed to fetch sha256 checksum"

**Solução**: Configure as variáveis de ambiente:

```bash
export PRISMA_CLI_BINARY_TARGETS="linux-musl"
export PRISMA_CACHE_DIR="~/.cache/prisma"
```

### Erro: "Could not find libquery-engine binary"

**Solução**: Force a regeneração do cliente:

```bash
rm -rf node_modules/@prisma/client
npx prisma generate
```

## 📚 Recursos Adicionais

- [Documentação oficial do Prisma](https://www.prisma.io/docs)
- [Prisma Client API](https://www.prisma.io/docs/reference/api-reference/prisma-client-reference)
- [Deploying Prisma Client](https://www.prisma.io/docs/reference/tools-and-interfaces/prisma-schema/generators)

## 💡 Dicas

1. **Sempre use `linux-musl`** como binaryTarget no NixOS
2. **Execute o script de setup** antes de usar o Prisma
3. **Mantenha o cache do Prisma** em `~/.cache/prisma`
4. **Regenere o cliente** após mudanças no schema
5. **Use migrações** para mudanças estruturais no banco
