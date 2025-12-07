# 📦 Guia de Migração: Separação dos Repositórios

## 🎯 Objetivo

Este documento descreve o processo de migração do monorepo `Agentes-de-Saude` para dois repositórios separados:

- **estomaterapia-backend**: API Backend (FastAPI + Google ADK)
- **estomaterapia-frontend**: Interface Web (Next.js PWA)

## 🏗️ Arquitetura Escolhida

### Opção B: OpenAPI como Fonte Única de Verdade ✅

**Por que escolhemos esta arquitetura:**

1. **Sincronização Automática**: Types TypeScript gerados do OpenAPI spec
2. **Single Source of Truth**: `openapi.yaml` no backend é a fonte única
3. **Versionamento Claro**: Mudanças na API são rastreáveis
4. **Documentação Viva**: Swagger UI sempre atualizado
5. **Compatível com CI/CD**: Geração automática de types em pipelines

**Como funciona:**

```
Backend (Python)                    Frontend (TypeScript)
─────────────────                   ──────────────────────
                                    
1. Atualizar API FastAPI            4. npm run generate-types
   ↓                                   ↓
2. Gerar openapi.yaml               5. src/types/api.ts criado
   (automático)                        ↓
   ↓                                6. Usar types TypeScript
3. Expor em /openapi.json              no código
```

## 📋 Checklist de Migração

### Fase 1: Preparação (✅ Completo)

- [x] Criar estrutura temporária em `temp-repo-split/`
- [x] Copiar código do backend para `estomaterapia-backend/`
- [x] Copiar código do frontend para `estomaterapia-frontend/`
- [x] Criar `openapi.yaml` no backend
- [x] Criar `.env.example` consolidados
- [x] Criar `README.md` para cada repo
- [x] Criar workflows CI/CD separados
- [x] Criar `docker-compose.dev.yml` multi-repo

### Fase 2: Criação dos Repositórios no GitHub

#### 2.1. Criar Projeto no GitHub

```bash
# 1. Acessar GitHub
# 2. Ir em Projects → New Project
# 3. Nome: "Estomaterapia - Sistema de Apoio Clínico"
# 4. Descrição: "Sistema inteligente para auxiliar enfermeiros estomaterapeutas"
# 5. Visibilidade: Private (recomendado para MVP)
# 6. Template: Board (Kanban)
```

#### 2.2. Criar Repositório Backend

```bash
# Via GitHub CLI (gh)
gh repo create mateuscarlos/estomaterapia-backend \
  --private \
  --description "Backend API - Sistema Estomaterapia (FastAPI + Google ADK)" \
  --license apache-2.0

# Ou via interface web:
# - Nome: estomaterapia-backend
# - Descrição: Backend API - Sistema Estomaterapia (FastAPI + Google ADK)
# - Visibilidade: Private
# - Licença: Apache 2.0
# - Branch padrão: develop
# - .gitignore: Python
```

#### 2.3. Criar Repositório Frontend

```bash
# Via GitHub CLI
gh repo create mateuscarlos/estomaterapia-frontend \
  --private \
  --description "Frontend PWA - Sistema Estomaterapia (Next.js + TypeScript)" \
  --license apache-2.0

# Ou via interface web:
# - Nome: estomaterapia-frontend
# - Descrição: Frontend PWA - Sistema Estomaterapia (Next.js + TypeScript)
# - Visibilidade: Private
# - Licença: Apache 2.0
# - Branch padrão: develop
# - .gitignore: Node
```

#### 2.4. Linkar Repositórios ao Projeto

```bash
# Na página do GitHub Project:
# 1. Settings → Linked repositories
# 2. Add repository → estomaterapia-backend
# 3. Add repository → estomaterapia-frontend
```

### Fase 3: Push Inicial

#### 3.1. Backend

```bash
cd D:\Repositorios\temp-repo-split\estomaterapia-backend

# Inicializar Git
git init
git branch -M develop

# Adicionar arquivos
git add .
git commit -m "chore: initial commit - backend API structure"

# Conectar ao remoto
git remote add origin https://github.com/mateuscarlos/estomaterapia-backend.git
git push -u origin develop

# Criar branch main
git checkout -b main
git push -u origin main
git checkout develop
```

#### 3.2. Frontend

```bash
cd D:\Repositorios\temp-repo-split\estomaterapia-frontend

# Inicializar Git
git init
git branch -M develop

# Adicionar arquivos
git add .
git commit -m "chore: initial commit - frontend PWA structure"

# Conectar ao remoto
git remote add origin https://github.com/mateuscarlos/estomaterapia-frontend.git
git push -u origin develop

# Criar branch main
git checkout -b main
git push -u origin main
git checkout develop
```

### Fase 4: Configuração de Secrets

#### 4.1. Backend (GitHub Secrets + GCP Secret Manager)

**GitHub Secrets** (para CI/CD):

```bash
# Via GitHub CLI
gh secret set GCP_PROJECT_ID --repo mateuscarlos/estomaterapia-backend
gh secret set GCP_SA_KEY --repo mateuscarlos/estomaterapia-backend
gh secret set FRONTEND_URL --repo mateuscarlos/estomaterapia-backend

# Ou via interface:
# Settings → Secrets and variables → Actions → New repository secret
```

**Secrets necessários:**

- `GCP_PROJECT_ID`: ID do projeto no Google Cloud
- `GCP_SA_KEY`: JSON da service account (com permissões Cloud Run)
- `FRONTEND_URL`: URL do frontend (ex: `https://estomaterapia.vercel.app`)
- `GOOGLE_API_KEY`: Chave da API Gemini (opcional, se não usar Secret Manager)
- `SUPABASE_URL`: URL do Supabase (opcional)
- `SUPABASE_SERVICE_KEY`: Chave de serviço (opcional)
- `SUPABASE_ANON_KEY`: Chave anônima (opcional)

**GCP Secret Manager** (para produção):

```bash
# Criar secrets no GCP
gcloud secrets create GOOGLE_API_KEY --data-file=- <<< "your_api_key"
gcloud secrets create JWT_SECRET_KEY --data-file=- <<< "your_jwt_secret"
gcloud secrets create SUPABASE_URL --data-file=- <<< "your_supabase_url"
gcloud secrets create SUPABASE_SERVICE_KEY --data-file=- <<< "your_service_key"
gcloud secrets create SUPABASE_ANON_KEY --data-file=- <<< "your_anon_key"
gcloud secrets create REDIS_URL --data-file=- <<< "your_redis_url"

# Dar permissão ao Cloud Run
gcloud secrets add-iam-policy-binding GOOGLE_API_KEY \
  --member="serviceAccount:YOUR_PROJECT_NUMBER-compute@developer.gserviceaccount.com" \
  --role="roles/secretmanager.secretAccessor"

# Repetir para todos os secrets
```

#### 4.2. Frontend (Vercel Environment Variables)

**Via Vercel CLI:**

```bash
cd estomaterapia-frontend

# Instalar Vercel CLI
npm i -g vercel

# Login
vercel login

# Link ao projeto
vercel link

# Adicionar secrets
vercel env add NEXT_PUBLIC_API_URL production
# Digite: https://estomaterapia-backend-xxx.a.run.app

vercel env add NEXT_PUBLIC_PILOT_MODE production
# Digite: false

vercel env add NEXT_PUBLIC_PREMIUM_FEATURES production
# Digite: false
```

**Via Vercel Dashboard:**

```
1. Acessar https://vercel.com/dashboard
2. Selecionar projeto estomaterapia-frontend
3. Settings → Environment Variables
4. Adicionar:
   - NEXT_PUBLIC_API_URL
   - NEXT_PUBLIC_PILOT_MODE
   - NEXT_PUBLIC_PREMIUM_FEATURES
   - NEXT_PUBLIC_APP_VERSION (opcional)
```

**GitHub Secrets (para CI/CD):**

```bash
gh secret set VERCEL_TOKEN --repo mateuscarlos/estomaterapia-frontend
gh secret set VERCEL_ORG_ID --repo mateuscarlos/estomaterapia-frontend
gh secret set VERCEL_PROJECT_ID --repo mateuscarlos/estomaterapia-frontend
gh secret set NEXT_PUBLIC_API_URL --repo mateuscarlos/estomaterapia-frontend
```

**Como obter Vercel IDs:**

```bash
# Obter ORG_ID e PROJECT_ID
vercel project ls

# Ou no arquivo .vercel/project.json após vercel link
cat .vercel/project.json
```

### Fase 5: Configuração de Branch Protection

#### Backend e Frontend (mesmas regras):

```bash
# Via GitHub CLI (para cada repo)
gh api repos/mateuscarlos/estomaterapia-backend/branches/main/protection \
  -X PUT \
  -F required_status_checks[strict]=true \
  -F required_status_checks[contexts][]=test \
  -F required_pull_request_reviews[required_approving_review_count]=1 \
  -F required_pull_request_reviews[dismiss_stale_reviews]=true \
  -F enforce_admins=false

# Repetir para estomaterapia-frontend
```

**Ou via interface:**

```
Settings → Branches → Add rule

- Branch name pattern: main
- ✅ Require pull request before merging
  - ✅ Require approvals: 1
  - ✅ Dismiss stale approvals
- ✅ Require status checks to pass
  - ✅ Require branches to be up to date
  - Status checks: test
- ✅ Do not allow bypassing settings (opcional)
```

### Fase 6: Desenvolvimento Local Multi-Repo

#### Setup Inicial

```bash
# Estrutura recomendada
mkdir ~/projects/estomaterapia
cd ~/projects/estomaterapia

# Clonar repos
git clone https://github.com/mateuscarlos/estomaterapia-backend.git
git clone https://github.com/mateuscarlos/estomaterapia-frontend.git

# Copiar docker-compose.dev.yml
cp estomaterapia-backend/docker-compose.dev.yml ./

# Estrutura final:
# estomaterapia/
#   ├── estomaterapia-backend/
#   ├── estomaterapia-frontend/
#   └── docker-compose.dev.yml
```

#### Configurar .env de cada repo

```bash
# Backend
cd estomaterapia-backend
cp .env.example .env
# Editar .env com suas credenciais

# Frontend
cd ../estomaterapia-frontend
cp .env.example .env.local
# Editar .env.local
```

#### Executar com Docker

```bash
cd ~/projects/estomaterapia

# Subir todos os serviços
docker-compose -f docker-compose.dev.yml up -d

# Ver logs
docker-compose -f docker-compose.dev.yml logs -f

# Parar
docker-compose -f docker-compose.dev.yml down
```

#### Executar sem Docker (desenvolvimento nativo)

**Backend:**

```bash
cd estomaterapia-backend

# Criar venv
python -m venv .venv
.\.venv\Scripts\Activate.ps1  # Windows
source .venv/bin/activate     # Linux/Mac

# Instalar deps
pip install -r requirements.txt

# Redis (via Docker)
docker run -d -p 6379:6379 redis:7-alpine

# Executar
uvicorn src.api.main:app --reload --port 8000
```

**Frontend:**

```bash
cd estomaterapia-frontend

# Instalar deps
npm install

# Executar
npm run dev
```

### Fase 7: Sincronização de Tipos (OpenAPI)

#### Backend: Expor OpenAPI Spec

O FastAPI já expõe automaticamente em:

- `/openapi.json` (JSON)
- `/docs` (Swagger UI)
- `/redoc` (ReDoc)

Certifique-se que `openapi.yaml` está atualizado:

```python
# src/api/main.py
from fastapi import FastAPI
from fastapi.openapi.utils import get_openapi

app = FastAPI()

def custom_openapi():
    if app.openapi_schema:
        return app.openapi_schema
    openapi_schema = get_openapi(
        title="Estomaterapia API",
        version="1.0.0",
        description="API para sistema de apoio à decisão clínica",
        routes=app.routes,
    )
    app.openapi_schema = openapi_schema
    return app.openapi_schema

app.openapi = custom_openapi
```

#### Frontend: Gerar Types

```bash
cd estomaterapia-frontend

# Instalar ferramenta
npm install --save-dev openapi-typescript

# Gerar types do backend local
npm run generate-types

# Ou do backend em produção
npm run generate-types:prod

# Resultado: src/types/api.ts criado
```

#### Usar Types Gerados

```typescript
// src/types/api.ts (gerado automaticamente)
export interface paths {
  "/api/v1/auth/login": {
    post: operations["loginUser"];
  };
  // ...
}

// src/lib/api-client.ts
import type { paths } from "@/types/api";

type LoginRequest = paths["/api/v1/auth/login"]["post"]["requestBody"]["content"]["application/json"];
type LoginResponse = paths["/api/v1/auth/login"]["post"]["responses"]["200"]["content"]["application/json"];

export async function login(data: LoginRequest): Promise<LoginResponse> {
  // ...
}
```

### Fase 8: Validação e Testes

#### Backend

```bash
cd estomaterapia-backend

# Lint
flake8 src

# Testes
pytest tests/ --cov=src

# Health check
curl http://localhost:8000/health

# Swagger
open http://localhost:8000/docs
```

#### Frontend

```bash
cd estomaterapia-frontend

# Lint
npm run lint

# Type check
npm run type-check

# Build
npm run build

# Health check
curl http://localhost:3000
```

#### CI/CD

```bash
# Trigger CI via push
git push origin develop

# Verificar no GitHub Actions:
# - Backend: https://github.com/mateuscarlos/estomaterapia-backend/actions
# - Frontend: https://github.com/mateuscarlos/estomaterapia-frontend/actions
```

### Fase 9: Deploy em Staging (Opcional)

#### Backend Staging

```bash
# Criar serviço de staging no Cloud Run
gcloud run deploy estomaterapia-backend-staging \
  --image gcr.io/$PROJECT_ID/estomaterapia-backend:latest \
  --platform managed \
  --region southamerica-east1 \
  --allow-unauthenticated \
  --set-env-vars ENVIRONMENT=staging
```

#### Frontend Staging

```bash
cd estomaterapia-frontend

# Deploy para preview
vercel --prod=false
```

### Fase 10: Deploy em Produção

#### Workflow Automático

```bash
# 1. Merge para main
git checkout main
git merge develop
git push origin main

# 2. GitHub Actions dispara automaticamente:
#    - Build
#    - Testes
#    - Deploy para Cloud Run (backend)
#    - Deploy para Vercel (frontend)

# 3. Verificar deployments:
#    - Backend: https://estomaterapia-backend-xxx.a.run.app/health
#    - Frontend: https://estomaterapia.vercel.app
```

## 🔄 Fluxo de Trabalho Diário

### Adicionar Nova Feature

```bash
# 1. Criar branch no repo apropriado
git checkout -b feature/nova-funcionalidade

# 2. Desenvolver e commitar
git commit -m "feat: adiciona nova funcionalidade"

# 3. Push e PR
git push origin feature/nova-funcionalidade
gh pr create --title "feat: adiciona nova funcionalidade"

# 4. CI/CD roda automaticamente
# 5. Review e merge
# 6. Deploy automático para produção (se main)
```

### Atualizar API (com mudança de contrato)

```bash
# BACKEND
cd estomaterapia-backend

# 1. Atualizar código FastAPI
# 2. Atualizar openapi.yaml (se necessário)
# 3. Commitar e push
git commit -m "feat(api): adiciona novo endpoint"
git push

# FRONTEND (após backend em produção)
cd estomaterapia-frontend

# 4. Gerar novos types
npm run generate-types:prod

# 5. Atualizar código TypeScript
# 6. Commitar e push
git commit -m "feat: integra novo endpoint da API"
git push
```

## 📊 Monitoramento Pós-Migração

### Backend (Cloud Run)

```bash
# Logs
gcloud run services logs read estomaterapia-backend \
  --region southamerica-east1 \
  --limit 50

# Métricas
gcloud run services describe estomaterapia-backend \
  --region southamerica-east1 \
  --format="value(status.url)"
```

### Frontend (Vercel)

```bash
# Logs
vercel logs estomaterapia-frontend

# Analytics
vercel analytics estomaterapia-frontend
```

## 🚨 Troubleshooting

### Erro: Types desatualizados no frontend

```bash
# Regerar types
cd estomaterapia-frontend
npm run generate-types:prod

# Se backend não estiver em produção ainda:
npm run generate-types
```

### Erro: CORS no frontend

```bash
# Verificar CORS_ORIGINS no backend
# Adicionar URL do frontend:
CORS_ORIGINS=http://localhost:3000,https://estomaterapia.vercel.app
```

### Erro: Secrets não encontrados no Cloud Run

```bash
# Verificar secrets no GCP
gcloud secrets list

# Dar permissões corretas
gcloud secrets add-iam-policy-binding SECRET_NAME \
  --member="serviceAccount:PROJECT_NUMBER-compute@developer.gserviceaccount.com" \
  --role="roles/secretmanager.secretAccessor"
```

## 📚 Recursos Adicionais

- **Backend README**: `estomaterapia-backend/README.md`
- **Frontend README**: `estomaterapia-frontend/README.md`
- **OpenAPI Spec**: `estomaterapia-backend/openapi.yaml`
- **Docker Compose**: `docker-compose.dev.yml`
- **GitHub Project**: https://github.com/users/mateuscarlos/projects/X

## ✅ Conclusão

Após completar todas as fases, você terá:

- ✅ Dois repositórios separados e funcionais
- ✅ CI/CD automatizado para ambos
- ✅ Sincronização de tipos via OpenAPI
- ✅ Desenvolvimento local com Docker
- ✅ Deploy automático em produção
- ✅ Secrets gerenciados por plataforma (GCP/Vercel)
- ✅ GitHub Project para gerenciamento

---

**Próximos Passos:**

1. Executar Fase 2: Criar repositórios no GitHub
2. Executar Fase 3: Push inicial do código
3. Executar Fase 4: Configurar secrets
4. Executar Fase 6: Testar desenvolvimento local
5. Executar Fase 10: Deploy em produção

**Dúvidas?** Consulte os READMEs individuais ou abra uma issue no projeto.
