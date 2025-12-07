# Configuração de Branch Protection

Este documento fornece instruções para configurar as regras de proteção de branches no GitHub conforme o GitFlow do projeto.

## Configuração via GitHub Web UI

### 1. Acessar Configurações

1. Vá para o repositório no GitHub
2. Clique em **Settings**
3. No menu lateral, clique em **Branches**
4. Clique em **Add branch protection rule**

### 2. Proteção da Branch `main`

**Branch name pattern**: `main`

**Configurações a habilitar**:

- [x] **Require a pull request before merging**
  - [x] Require approvals: `1` (ou mais, conforme necessário)
  - [x] Dismiss stale pull request approvals when new commits are pushed
  - [x] Require review from Code Owners (se houver CODEOWNERS)
  
- [x] **Require status checks to pass before merging**
  - [x] Require branches to be up to date before merging
  - Status checks obrigatórios:
    - `test` (Lint & Build)
    - Outros checks de CI que você configurar
  
- [x] **Require conversation resolution before merging**

- [x] **Require signed commits** (recomendado)

- [x] **Require linear history** (opcional, mas recomendado)

- [x] **Do not allow bypassing the above settings**

- [x] **Restrict who can push to matching branches**
  - Deixar vazio ou adicionar apenas admins

**Regras a NÃO habilitar** (para evitar bloqueios):
- [ ] Include administrators (deixe desmarcado para permitir hotfixes emergenciais)

**Regras adicionais**:
- [x] **Allow force pushes**: Desabilitar
- [x] **Allow deletions**: Desabilitar

### 3. Proteção da Branch `develop`

**Branch name pattern**: `develop`

**Configurações a habilitar**:

- [x] **Require a pull request before merging**
  - [x] Require approvals: `1` (pode ser menos rigoroso que main)
  - [ ] Dismiss stale pull request approvals when new commits are pushed (opcional)
  
- [x] **Require status checks to pass before merging**
  - [x] Require branches to be up to date before merging
  - Status checks obrigatórios:
    - `test` (Lint & Build)
  
- [x] **Require conversation resolution before merging**

- [ ] **Require signed commits** (opcional)

**Regras adicionais**:
- [x] **Allow force pushes**: Desabilitar
- [x] **Allow deletions**: Desabilitar

### 4. Proteção das Branches `release/*`

**Branch name pattern**: `release/*`

**Configurações a habilitar**:

- [x] **Require a pull request before merging**
  - [x] Require approvals: `1`
  
- [x] **Require status checks to pass before merging**
  - [x] Require branches to be up to date before merging
  - Status checks obrigatórios:
    - `test` (Lint & Build)
  
- [x] **Require conversation resolution before merging**

**Regras adicionais**:
- [x] **Allow force pushes**: Desabilitar
- [ ] **Allow deletions**: Habilitar (branches de release são temporárias)

### 5. Proteção das Branches `hotfix/*` (Opcional)

**Branch name pattern**: `hotfix/*`

**Configurações a habilitar**:

- [x] **Require a pull request before merging**
  - [x] Require approvals: `1`
  
- [x] **Require status checks to pass before merging**
  - Status checks obrigatórios:
    - `test` (Lint & Build)

**Regras adicionais**:
- [x] **Allow force pushes**: Desabilitar
- [ ] **Allow deletions**: Habilitar (branches de hotfix são temporárias)

## Configuração via GitHub CLI (gh)

```bash
# Instalar GitHub CLI se necessário
# https://cli.github.com/

# Login
gh auth login

# Navegar até o diretório do repositório
cd /caminho/para/repositorio

# Proteção da branch main
gh api repos/:owner/:repo/branches/main/protection \
  --method PUT \
  --input - <<EOF
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["test"]
  },
  "enforce_admins": false,
  "required_pull_request_reviews": {
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": false,
    "required_approving_review_count": 1
  },
  "restrictions": null,
  "required_linear_history": true,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
EOF

# Proteção da branch develop
gh api repos/:owner/:repo/branches/develop/protection \
  --method PUT \
  --input - <<EOF
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["test"]
  },
  "enforce_admins": false,
  "required_pull_request_reviews": {
    "dismiss_stale_reviews": false,
    "require_code_owner_reviews": false,
    "required_approving_review_count": 1
  },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
EOF
```

## Configuração de CODEOWNERS (Opcional)

Crie o arquivo `.github/CODEOWNERS` para definir revisores automáticos:

```
# CODEOWNERS
# Estas pessoas serão automaticamente solicitadas para revisar PRs

# Global owners
*       @seu-usuario

# Frontend code
/src/**/*.{ts,tsx,js,jsx}    @frontend-team
/src/components/**           @frontend-team

# Styles
/src/styles/**               @frontend-team @design-team

# Infrastructure
/.github/**                  @devops-team
/Dockerfile                  @devops-team

# Documentation
*.md                         @tech-writers @frontend-team

# Configuration files
*.json                       @frontend-team
vercel.json                  @devops-team
```

## Verificação da Configuração

Após configurar as proteções, teste:

1. **Tentar push direto para main/develop**:
   ```bash
   git checkout main
   # Deve falhar
   git push origin main
   ```

2. **Criar PR sem aprovação**:
   - Criar PR para main
   - Tentar merge sem aprovação
   - Deve ser bloqueado

3. **Criar PR com testes falhando**:
   - Criar PR que quebra testes
   - Tentar merge
   - Deve ser bloqueado

## Scripts de Automação

### PowerShell Script para Configurar Proteções

```powershell
# setup-branch-protection.ps1

$owner = "seu-usuario"
$repo = "estomaterapia-frontend"

# Proteção main
gh api repos/$owner/$repo/branches/main/protection `
  --method PUT `
  --input protection-main.json

# Proteção develop
gh api repos/$owner/$repo/branches/develop/protection `
  --method PUT `
  --input protection-develop.json

Write-Host "✅ Branch protection rules configured successfully!"
```

### Arquivos JSON de Configuração

**protection-main.json**:
```json
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["test"]
  },
  "enforce_admins": false,
  "required_pull_request_reviews": {
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": false,
    "required_approving_review_count": 1
  },
  "restrictions": null,
  "required_linear_history": true,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
```

**protection-develop.json**:
```json
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["test"]
  },
  "enforce_admins": false,
  "required_pull_request_reviews": {
    "dismiss_stale_reviews": false,
    "require_code_owner_reviews": false,
    "required_approving_review_count": 1
  },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
```

## Troubleshooting

### Problema: Não consigo fazer merge mesmo com aprovação

**Solução**: Verifique se:
1. Todos os status checks estão passando
2. A branch está atualizada com a base
3. Todas as conversas foram resolvidas

### Problema: Preciso fazer um hotfix urgente e as proteções estão bloqueando

**Solução**: 
1. Se você é admin, pode temporariamente desabilitar "Include administrators"
2. Faça o hotfix necessário
3. Reabilite a proteção imediatamente

### Problema: Status check "test" não aparece como opção

**Solução**:
1. Execute o workflow pelo menos uma vez
2. Aguarde alguns minutos
3. O check aparecerá na lista de checks disponíveis

## Próximos Passos

1. Configure as proteções para ambos os repositórios (backend e frontend)
2. Teste o fluxo completo criando uma feature branch
3. Documente quaisquer ajustes específicos do seu time
4. Treine a equipe no novo GitFlow

## Referências

- [GitHub Branch Protection](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)
- [CODEOWNERS](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners)
- [GitHub CLI](https://cli.github.com/)
