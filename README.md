# 🏥 Estomaterapia - Frontend

Interface web PWA para o sistema de apoio à decisão clínica em estomaterapia, construído com Next.js 14 e TypeScript.

> **Repositório Backend**: [estomaterapia-backend](https://github.com/mateuscarlos/estomaterapia-backend)

## ⚡ Quick Start

### 1️⃣ Pré-requisitos

- Node.js 18+ e npm/yarn/pnpm
- Backend rodando (localmente ou em produção)

### 2️⃣ Configuração Local

```bash
# Clone o repositório
git clone https://github.com/mateuscarlos/estomaterapia-frontend.git
cd estomaterapia-frontend

# Instale dependências
npm install
# ou
yarn install

# Configure variáveis de ambiente
cp .env.example .env.local
# Edite .env.local com a URL do backend

# Execute em modo desenvolvimento
npm run dev
# ou
yarn dev
```

### 3️⃣ Acesse a aplicação

- **Frontend**: <http://localhost:3000>
- **Produção**: <https://estomaterapia.vercel.app>

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                     Frontend (Next.js PWA)                  │
│                  Deploy: Vercel                             │
│  ┌──────────────────────────────────────────────────────┐   │
│  │           App Router (Server Components)             │   │
│  └────┬───────────────┬───────────────┬──────────────┬──┘   │
│       │               │               │              │       │
│  ┌────▼────┐     ┌────▼────┐    ┌────▼────┐   ┌────▼────┐  │
│  │  Auth   │     │Dashboard│    │ Components│   │  Hooks  │  │
│  │ Context │     │  Pages  │    │    UI     │   │ Custom  │  │
│  └─────────┘     └─────────┘    └──────────┘   └─────────┘  │
└─────────────────────────────┬───────────────────────────────┘
                              │ HTTPS/REST
┌─────────────────────────────▼───────────────────────────────┐
│            Backend API (FastAPI + Google ADK)               │
│              Deploy: Google Cloud Run                       │
└─────────────────────────────────────────────────────────────┘
```

## 🛠️ Stack Tecnológica

- **Framework**: Next.js 14+ (App Router)
- **React**: 18.3.0+
- **TypeScript**: 5.4.0+
- **Styling**: Tailwind CSS 3.4.0+
- **State Management**: TanStack React Query 5.28.0
- **PWA**: next-pwa 5.6.0
- **Validation**: Zod 3.23.0
- **Icons**: Lucide React
- **Deploy**: Vercel.

## 📁 Estrutura do Projeto

```
estomaterapia-frontend/
├── src/
│   ├── app/                    # Next.js App Router
│   │   ├── layout.tsx          # Layout raiz
│   │   ├── page.tsx            # Landing page
│   │   ├── login/              # Página de login
│   │   ├── register/           # Página de registro
│   │   └── dashboard/          # Dashboard autenticado
│   ├── components/
│   │   ├── ui/                 # Componentes base (Tailwind)
│   │   ├── DisclaimerBanner.tsx
│   │   └── ProtectedRoute.tsx
│   ├── contexts/
│   │   └── AuthContext.tsx     # Contexto de autenticação
│   ├── lib/
│   │   ├── api-client.ts       # Cliente HTTP tipado
│   │   └── utils.ts            # Utilitários
│   ├── types/                  # Tipos TypeScript (gerados do OpenAPI)
│   │   ├── auth.ts
│   │   └── clinical.ts
│   ├── hooks/                  # Custom hooks
│   └── styles/
│       └── globals.css
├── public/
│   └── manifest.json           # PWA manifest
├── .env.example                # Template de variáveis
├── next.config.js              # Configuração Next.js
├── tailwind.config.ts          # Configuração Tailwind
└── package.json
```

## 🔐 Variáveis de Ambiente

Crie um arquivo `.env.local` baseado em `.env.example`:

```env
# Backend API URL
NEXT_PUBLIC_API_URL=http://localhost:8000

# Feature Flags
NEXT_PUBLIC_PILOT_MODE=false
NEXT_PUBLIC_PREMIUM_FEATURES=false

# App Version
NEXT_PUBLIC_APP_VERSION=1.0.0

# Analytics (opcional)
NEXT_PUBLIC_GA_ID=G-XXXXXXXXXX
```

### Secrets no Vercel (Produção)

Os secrets são gerenciados via **Vercel Environment Variables**:

- `NEXT_PUBLIC_API_URL` → URL do backend em produção
- `NEXT_PUBLIC_PILOT_MODE` → Flag de modo piloto
- `NEXT_PUBLIC_PREMIUM_FEATURES` → Flag de features premium

**Configuração via CLI:**

```bash
vercel env add NEXT_PUBLIC_API_URL production
# Digite: https://estomaterapia-backend-xxx.a.run.app
```

## 🚀 Deploy

### Deploy Automático (Vercel + GitHub)

Push para `main` dispara deploy automático:

```bash
git push origin main
```

O Vercel detecta automaticamente mudanças e faz deploy.

### Deploy Manual via CLI

```bash
# Install Vercel CLI
npm i -g vercel

# Login
vercel login

# Deploy to production
vercel --prod
```

## 🔄 Sincronização de Tipos com Backend

Os tipos TypeScript são **gerados automaticamente** do OpenAPI spec do backend:

### Setup (primeira vez)

```bash
npm install --save-dev openapi-typescript
```

### Gerar tipos

```bash
# Gerar tipos do backend local
npm run generate-types

# Ou do backend em produção
npm run generate-types:prod
```

Adicione ao `package.json`:

```json
{
  "scripts": {
    "generate-types": "openapi-typescript http://localhost:8000/openapi.json -o src/types/api.ts",
    "generate-types:prod": "openapi-typescript https://estomaterapia-backend-xxx.a.run.app/openapi.json -o src/types/api.ts"
  }
}
```

## 🧪 Testes

```bash
# Executar testes (quando configurado)
npm test

# Testes E2E com Playwright
npm run test:e2e

# Lint
npm run lint

# Type check
npm run type-check
```

## 📦 Build

```bash
# Build de produção
npm run build

# Preview do build
npm run start
```

## 🎨 PWA Features

A aplicação é uma PWA completa:

- **Offline Support**: Service Worker com cache de assets
- **Install Prompt**: Instalável em dispositivos móveis e desktop
- **App Manifest**: Ícones e splash screens configurados
- **Push Notifications**: (planejado)

### Configuração PWA

Edite `public/manifest.json`:

```json
{
  "name": "Estomaterapia",
  "short_name": "Estomaterapia",
  "description": "Sistema de apoio à decisão clínica",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#3b82f6"
}
```

## 🤝 Contribuindo

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/nova-funcionalidade`)
3. Commit suas mudanças (`git commit -m 'feat: adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/nova-funcionalidade`)
5. Abra um Pull Request

### Convenção de Commits

Usamos [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` Nova funcionalidade
- `fix:` Correção de bug
- `docs:` Mudanças na documentação
- `style:` Formatação de código
- `refactor:` Refatoração de código
- `test:` Adição de testes
- `chore:` Tarefas de manutenção

### Code Style

```bash
# Formatar código
npm run format

# Lint
npm run lint

# Type check
npm run type-check
```

## 📄 Licença

Este projeto está licenciado sob a Apache License 2.0 - veja o arquivo [LICENSE](LICENSE) para detalhes.

## 🔗 Links Relacionados

- **Backend**: [estomaterapia-backend](https://github.com/mateuscarlos/estomaterapia-backend)
- **Documentação Next.js**: [nextjs.org/docs](https://nextjs.org/docs)
- **Vercel**: [vercel.com](https://vercel.com)
- **App em Produção**: <https://estomaterapia.vercel.app>

## 📞 Suporte

- Issues: <https://github.com/mateuscarlos/estomaterapia-frontend/issues>
- Discussões: <https://github.com/mateuscarlos/estomaterapia-frontend/discussions>

---

**Desenvolvido com ❤️ usando Next.js e TypeScript**
