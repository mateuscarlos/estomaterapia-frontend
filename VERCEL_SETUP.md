# 🚀 Configuração do Frontend no Vercel

**Data:** 06/12/2024  
**Status:** 🔄 Em Progresso

---

## 📋 Informações do Projeto

- **Projeto Vercel:** `agentes-estomaterapia`
- **Project ID:** `prj_aFrmKy1qG6ZsFoFqJK3cCnOxn77C`
- **Org ID:** `team_BtihbvoqM9M0giKpDBTA98OL`
- **Backend URL:** https://estomaterapia-backend-417725422090.southamerica-east1.run.app

---

## ✅ Checklist de Configuração

### Passo 1: Configurar Environment Variables no Vercel

#### Variáveis Obrigatórias

##### 1. NEXT_PUBLIC_API_URL (Production)
```bash
vercel env add NEXT_PUBLIC_API_URL production
# Valor: https://estomaterapia-backend-417725422090.southamerica-east1.run.app
```
**Status:** [ ] Pendente

##### 2. NEXT_PUBLIC_PILOT_MODE (Production)
```bash
vercel env add NEXT_PUBLIC_PILOT_MODE production
# Valor: false
```
**Status:** [ ] Pendente

##### 3. NEXT_PUBLIC_PREMIUM_FEATURES (Production)
```bash
vercel env add NEXT_PUBLIC_PREMIUM_FEATURES production
# Valor: false
```
**Status:** [ ] Pendente

#### Variáveis Opcionais

##### 4. NEXT_PUBLIC_APP_NAME
```bash
vercel env add NEXT_PUBLIC_APP_NAME production
# Valor: Estomaterapia
```
**Status:** [ ] Pendente

##### 5. NEXT_PUBLIC_APP_VERSION
```bash
vercel env add NEXT_PUBLIC_APP_VERSION production
# Valor: 1.0.0
```
**Status:** [ ] Pendente

##### 6. NEXT_PUBLIC_PWA_ENABLED
```bash
vercel env add NEXT_PUBLIC_PWA_ENABLED production
# Valor: true
```
**Status:** [ ] Pendente

---

### Passo 2: Configurar GitHub Secrets (CI/CD)

##### 1. VERCEL_TOKEN
```bash
gh secret set VERCEL_TOKEN --repo mateuscarlos/estomaterapia-frontend
# Obter em: https://vercel.com/account/tokens
```
**Status:** [ ] Pendente

##### 2. VERCEL_ORG_ID
```bash
gh secret set VERCEL_ORG_ID --repo mateuscarlos/estomaterapia-frontend --body "team_BtihbvoqM9M0giKpDBTA98OL"
```
**Status:** [ ] Pendente

##### 3. VERCEL_PROJECT_ID
```bash
gh secret set VERCEL_PROJECT_ID --repo mateuscarlos/estomaterapia-frontend --body "prj_aFrmKy1qG6ZsFoFqJK3cCnOxn77C"
```
**Status:** [ ] Pendente

##### 4. NEXT_PUBLIC_API_URL (para CI)
```bash
gh secret set NEXT_PUBLIC_API_URL --repo mateuscarlos/estomaterapia-frontend --body "https://estomaterapia-backend-417725422090.southamerica-east1.run.app"
```
**Status:** [ ] Pendente

---

### Passo 3: Atualizar Backend CORS

O backend precisa permitir requisições do frontend Vercel. Após o primeiro deploy, adicionar a URL do frontend:

```bash
# Obter URL do Vercel após primeiro deploy
vercel --prod

# Atualizar CORS no backend
gcloud run services update estomaterapia-backend \
  --region southamerica-east1 \
  --set-env-vars "CORS_ORIGINS=https://agentes-estomaterapia.vercel.app,http://localhost:3000"
```

**Status:** [ ] Pendente (aguardando primeiro deploy)

---

## 🎯 Opção A: Via Vercel CLI (Recomendado)

### Setup Inicial

```bash
# Navegar para o diretório do frontend
cd d:\Repositorios\temp-repo-split\estomaterapia-frontend

# Verificar se Vercel CLI está instalado
vercel --version

# Se não estiver instalado:
npm install -g vercel

# Login (se necessário)
vercel login

# O projeto já está linkado, verificar:
cat .vercel/project.json
```

### Adicionar Environment Variables

```bash
# Produção
vercel env add NEXT_PUBLIC_API_URL production
# Quando solicitado, digite: https://estomaterapia-backend-417725422090.southamerica-east1.run.app

vercel env add NEXT_PUBLIC_PILOT_MODE production
# Quando solicitado, digite: false

vercel env add NEXT_PUBLIC_PREMIUM_FEATURES production
# Quando solicitado, digite: false

vercel env add NEXT_PUBLIC_APP_NAME production
# Quando solicitado, digite: Estomaterapia

vercel env add NEXT_PUBLIC_APP_VERSION production
# Quando solicitado, digite: 1.0.0

vercel env add NEXT_PUBLIC_PWA_ENABLED production
# Quando solicitado, digite: true
```

### Preview (Development)

Se desejar configurar também para preview/development:

```bash
vercel env add NEXT_PUBLIC_API_URL preview
# Digite: https://estomaterapia-backend-417725422090.southamerica-east1.run.app

vercel env add NEXT_PUBLIC_PILOT_MODE preview
# Digite: true

vercel env add NEXT_PUBLIC_PREMIUM_FEATURES preview
# Digite: false
```

### Verificar Environment Variables

```bash
# Listar todas as variáveis
vercel env ls

# Puxar variáveis para local (opcional)
vercel env pull .env.local
```

---

## 🎯 Opção B: Via Vercel Dashboard

### Passo a Passo

1. **Acessar Vercel Dashboard**
   - URL: https://vercel.com/dashboard
   - Login com sua conta

2. **Selecionar o Projeto**
   - Nome: `agentes-estomaterapia`
   - Ou acessar diretamente: https://vercel.com/team_BtihbvoqM9M0giKpDBTA98OL/agentes-estomaterapia

3. **Acessar Settings**
   - Clicar em "Settings" no menu superior
   - Selecionar "Environment Variables" no menu lateral

4. **Adicionar Variáveis**

   Para cada variável:
   - Clicar em "Add New"
   - **Name:** Nome da variável (ex: `NEXT_PUBLIC_API_URL`)
   - **Value:** Valor da variável
   - **Environment:** Selecionar `Production`, `Preview`, e/ou `Development`
   - Clicar em "Save"

   Variáveis a adicionar:

   | Name | Value | Environments |
   |------|-------|--------------|
   | `NEXT_PUBLIC_API_URL` | `https://estomaterapia-backend-417725422090.southamerica-east1.run.app` | Production, Preview |
   | `NEXT_PUBLIC_PILOT_MODE` | `false` | Production |
   | `NEXT_PUBLIC_PILOT_MODE` | `true` | Preview |
   | `NEXT_PUBLIC_PREMIUM_FEATURES` | `false` | Production, Preview |
   | `NEXT_PUBLIC_APP_NAME` | `Estomaterapia` | Production, Preview |
   | `NEXT_PUBLIC_APP_VERSION` | `1.0.0` | Production, Preview |
   | `NEXT_PUBLIC_PWA_ENABLED` | `true` | Production, Preview |

5. **Salvar Alterações**
   - As variáveis serão aplicadas no próximo deploy

---

## 🚀 Deploy

### Deploy Manual

```bash
cd d:\Repositorios\temp-repo-split\estomaterapia-frontend

# Preview deploy
vercel

# Production deploy
vercel --prod
```

### Deploy Automático (via Git)

```bash
# Fazer push para main
git checkout main
git merge develop
git push origin main

# Vercel irá detectar e fazer deploy automaticamente
```

---

## ✅ Validação

### Após Deploy

1. **Verificar URL do Deploy**
   ```bash
   vercel ls
   ```

2. **Testar Endpoints**
   ```bash
   # Homepage
   curl https://agentes-estomaterapia.vercel.app

   # Verificar se API URL está correta
   # Abrir DevTools → Network → Verificar chamadas à API
   ```

3. **Validar Environment Variables**
   ```bash
   # Verificar no código-fonte da página (view-source)
   # Procurar por window.__NEXT_DATA__
   ```

4. **Testar Funcionalidades**
   - [ ] Login funciona
   - [ ] Consultas à API funcionam
   - [ ] PWA instala corretamente
   - [ ] Não há erros de CORS

---

## 🔧 Troubleshooting

### Erro: Environment variables não aparecem

```bash
# Verificar se variáveis estão configuradas
vercel env ls

# Puxar variáveis localmente
vercel env pull .env.local

# Fazer novo deploy
vercel --prod --force
```

### Erro: CORS blocked

```bash
# Atualizar CORS no backend
gcloud run services update estomaterapia-backend \
  --region southamerica-east1 \
  --update-env-vars "CORS_ORIGINS=https://agentes-estomaterapia.vercel.app,http://localhost:3000"

# Ou criar secret no GCP
echo "https://agentes-estomaterapia.vercel.app,http://localhost:3000" | \
  gcloud secrets create CORS_ORIGINS --data-file=-
```

### Erro: Build failed

```bash
# Verificar logs no Vercel Dashboard
# Ou via CLI:
vercel logs

# Testar build localmente
npm run build

# Verificar Node version no vercel.json
cat vercel.json
```

---

## 📚 Recursos Úteis

### Links

- **Vercel Dashboard:** https://vercel.com/dashboard
- **Project Settings:** https://vercel.com/team_BtihbvoqM9M0giKpDBTA98OL/agentes-estomaterapia/settings
- **Environment Variables:** https://vercel.com/team_BtihbvoqM9M0giKpDBTA98OL/agentes-estomaterapia/settings/environment-variables
- **Deployments:** https://vercel.com/team_BtihbvoqM9M0giKpDBTA98OL/agentes-estomaterapia/deployments
- **Vercel Tokens:** https://vercel.com/account/tokens

### Comandos Rápidos

```bash
# Status do projeto
vercel inspect

# Listar deployments
vercel ls

# Ver logs
vercel logs

# Abrir no navegador
vercel open

# Remover projeto (cuidado!)
# vercel remove
```

---

## 📝 Próximos Passos

Após configuração completa:

1. [ ] Fazer primeiro deploy em produção
2. [ ] Obter URL final do Vercel
3. [ ] Atualizar CORS no backend com URL do Vercel
4. [ ] Atualizar GitHub Secret `FRONTEND_URL` no backend
5. [ ] Testar integração completa frontend-backend
6. [ ] Configurar domínio customizado (opcional)
7. [ ] Ativar Analytics da Vercel (opcional)

---

**Status Final:** [ ] Configuração Completa | [ ] Deploy Realizado | [ ] Validado
