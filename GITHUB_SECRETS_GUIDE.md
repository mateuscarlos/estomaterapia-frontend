# 🔐 Guia Rápido - GitHub Secrets para CI/CD

## 📋 Informações Obtidas do Vercel CLI

### Comandos Usados:
```bash
# Verificar usuário autenticado
npx vercel whoami
# Resultado: mateuscarlos

# Ver informações do projeto (já linkado)
cat .vercel/project.json
```

### Valores Obtidos:
```json
{
  "projectId": "prj_aFrmKy1qG6ZsFoFqJK3cCnOxn77C",
  "orgId": "team_BtihbvoqM9M0giKpDBTA98OL",
  "projectName": "agentes-estomaterapia"
}
```

---

## 🚀 Configuração Automatizada

### Passo 1: Obter VERCEL_TOKEN

**IMPORTANTE:** Você precisa criar o token manualmente no Vercel Dashboard:

1. **Acesse:** https://vercel.com/account/tokens
2. **Clique em:** "Create Token"
3. **Nome:** `GitHub Actions CI/CD`
4. **Scope:** Full Account
5. **Expiration:** No Expiration (ou conforme sua política)
6. **Copie o token** (você só verá uma vez!)

### Passo 2: Executar Script de Configuração

```powershell
cd d:\Repositorios\temp-repo-split\estomaterapia-frontend
./setup-github-secrets.ps1
```

O script irá:
- ✅ Solicitar o VERCEL_TOKEN
- ✅ Configurar todos os secrets do **frontend**
- ✅ Configurar secrets do **backend** (GCP_PROJECT_ID, FRONTEND_URL)
- ✅ Listar todos os secrets configurados

---

## 📝 Secrets Configurados

### Frontend (estomaterapia-frontend)

| Secret | Valor | Descrição |
|--------|-------|-----------|
| `VERCEL_TOKEN` | *(manual)* | Token de acesso da Vercel API |
| `VERCEL_ORG_ID` | `team_BtihbvoqM9M0giKpDBTA98OL` | ID da organização Vercel |
| `VERCEL_PROJECT_ID` | `prj_aFrmKy1qG6ZsFoFqJK3cCnOxn77C` | ID do projeto no Vercel |
| `NEXT_PUBLIC_API_URL` | `https://estomaterapia-backend-417725422090.southamerica-east1.run.app` | URL do backend |

### Backend (estomaterapia-backend)

| Secret | Valor | Descrição |
|--------|-------|-----------|
| `GCP_PROJECT_ID` | `estomaterapia-ai` | ID do projeto GCP |
| `FRONTEND_URL` | `https://agentes-estomaterapia.vercel.app` | URL do frontend |
| `GCP_SA_KEY` | *(pendente)* | Service Account Key (JSON) |

---

## 🔧 Configuração Manual (Alternativa)

Se preferir configurar manualmente via GitHub CLI:

### Frontend

```bash
# VERCEL_TOKEN (cole o valor quando solicitado)
gh secret set VERCEL_TOKEN --repo mateuscarlos/estomaterapia-frontend

# VERCEL_ORG_ID
echo "team_BtihbvoqM9M0giKpDBTA98OL" | gh secret set VERCEL_ORG_ID --repo mateuscarlos/estomaterapia-frontend

# VERCEL_PROJECT_ID
echo "prj_aFrmKy1qG6ZsFoFqJK3cCnOxn77C" | gh secret set VERCEL_PROJECT_ID --repo mateuscarlos/estomaterapia-frontend

# NEXT_PUBLIC_API_URL
echo "https://estomaterapia-backend-417725422090.southamerica-east1.run.app" | gh secret set NEXT_PUBLIC_API_URL --repo mateuscarlos/estomaterapia-frontend
```

### Backend

```bash
# GCP_PROJECT_ID
echo "estomaterapia-ai" | gh secret set GCP_PROJECT_ID --repo mateuscarlos/estomaterapia-backend

# FRONTEND_URL
echo "https://agentes-estomaterapia.vercel.app" | gh secret set FRONTEND_URL --repo mateuscarlos/estomaterapia-backend

# GCP_SA_KEY (via arquivo)
cd d:\Repositorios\temp-repo-split\estomaterapia-backend
./setup-service-account.ps1
```

---

## ✅ Verificar Secrets Configurados

```bash
# Frontend
gh secret list --repo mateuscarlos/estomaterapia-frontend

# Backend
gh secret list --repo mateuscarlos/estomaterapia-backend
```

---

## 🎯 Próximos Passos

### 1. Configurar GCP_SA_KEY (Backend)

```bash
cd d:\Repositorios\temp-repo-split\estomaterapia-backend
./setup-service-account.ps1
```

### 2. Criar Workflows de CI/CD

Criar arquivos `.github/workflows/deploy.yml` em ambos os repositórios.

### 3. Testar CI/CD

```bash
# Frontend
cd d:\Repositorios\temp-repo-split\estomaterapia-frontend
git checkout -b test-cicd
echo "# Test CI/CD" >> README.md
git add README.md
git commit -m "test: CI/CD workflow"
git push origin test-cicd
# Abrir PR no GitHub e verificar Actions

# Backend
cd d:\Repositorios\temp-repo-split\estomaterapia-backend
git checkout -b test-cicd
echo "# Test CI/CD" >> README.md
git add README.md
git commit -m "test: CI/CD workflow"
git push origin test-cicd
# Abrir PR no GitHub e verificar Actions
```

---

## 🔍 Comandos Úteis

### Vercel CLI

```bash
# Ver informações do usuário
npx vercel whoami

# Ver informações do projeto
npx vercel inspect

# Listar projetos
npx vercel projects ls

# Ver team/org info
npx vercel teams ls

# Ver environment variables
npx vercel env ls
```

### GitHub CLI

```bash
# Listar secrets
gh secret list --repo owner/repo

# Adicionar secret
gh secret set SECRET_NAME --repo owner/repo

# Adicionar secret de arquivo
gh secret set SECRET_NAME --repo owner/repo < file.json

# Remover secret
gh secret delete SECRET_NAME --repo owner/repo
```

---

## 📚 Referências

- **Vercel Tokens:** https://vercel.com/account/tokens
- **GitHub Secrets:** https://docs.github.com/en/actions/security-guides/encrypted-secrets
- **Vercel CLI Docs:** https://vercel.com/docs/cli
- **GitHub CLI Docs:** https://cli.github.com/manual/

---

## ⚠️ Notas de Segurança

1. **NUNCA** commite secrets no código
2. **Tokens devem ter expiração** quando possível
3. **Rotacione secrets regularmente**
4. **Use secrets específicos por ambiente** (dev/staging/prod)
5. **GCP_SA_KEY:** Use Service Account com permissões mínimas necessárias
6. **VERCEL_TOKEN:** Considere criar tokens específicos por projeto

---

## 🆘 Troubleshooting

### Erro: "gh: command not found"

```bash
# Instalar GitHub CLI
winget install GitHub.cli
# Ou baixar de: https://cli.github.com/
```

### Erro: "Not authenticated"

```bash
# Login no GitHub CLI
gh auth login

# Login no Vercel CLI
npx vercel login
```

### Secret não aparece na lista

```bash
# Verificar se foi adicionado corretamente
gh secret list --repo owner/repo

# Tentar adicionar novamente
echo "valor" | gh secret set SECRET_NAME --repo owner/repo
```

---

**✅ Com todos os secrets configurados, seu CI/CD estará pronto para deploy automático!**
