{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    # Node.js 20 - Runtime JavaScript
    nodejs_20
    
    # Gerenciadores de pacotes
    nodePackages.npm
    yarn
    
    # TypeScript e ferramentas de desenvolvimento
    nodePackages.typescript
    nodePackages.ts-node
    
    # NestJS CLI
    nodePackages."@nestjs/cli"
    
    # Prisma CLI
    nodePackages.prisma
    
    # Ferramentas de desenvolvimento
    git
    vim
    curl
    wget
    
    # Ferramentas de rede e debugging
    netcat
    lsof
    
    # Ferramentas de build e desenvolvimento
    nodePackages.prettier
    nodePackages.eslint
  ];

  shellHook = ''
    export PATH="$PWD/node_modules/.bin:$PATH"
    
    echo "🚀 Ambiente Meteora Backend carregado!"
    echo "📦 Node.js versão: $(node --version)"
    echo "📦 NPM versão: $(npm --version)"
    echo "📦 Yarn versão: $(yarn --version)"
    echo "📦 TypeScript versão: $(npx tsc --version)"
    echo "📦 NestJS CLI versão: $(npx nest --version)"
    echo "📦 Prisma CLI versão: $(npx prisma --version)"
    echo ""
    echo "💡 Comandos úteis:"
    echo "  - npm install: Instalar dependências"
    echo "  - npm run start:dev: Iniciar em modo desenvolvimento"
    echo "  - npm run build: Build do projeto"
    echo "  - npm run test: Executar testes"
    echo "  - nest generate: Gerar componentes NestJS"
    echo "  - nest generate resolver users: Criar resolver GraphQL"
    echo "  - nest generate service users: Criar service"
    echo "  - nest generate module users: Criar module"
    echo "  - npx prisma init: Inicializar Prisma"
    echo "  - npx prisma generate: Gerar cliente Prisma"
    echo "  - npx prisma db push: Sincronizar schema com banco"
    echo ""
    echo "🌐 GraphQL Playground: http://localhost:3000/graphql"
    echo "📚 Documentação: https://docs.nestjs.com/graphql/quick-start"
    echo ""
  '';

  # Configurar variáveis de ambiente
  NODE_ENV = "development";
  NPM_CONFIG_PREFIX = "~/.npm-global";
  
  # Configurar cache do Prisma
  PRISMA_CACHE_DIR = "~/.cache/prisma";
}
