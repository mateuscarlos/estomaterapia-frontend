# GitFlow - Estomaterapia

## Visão Geral

Este documento descreve o fluxo de trabalho Git (GitFlow) adotado para o projeto Estomaterapia, incluindo convenções de branches, processo de desenvolvimento e deploy.

## Modelo de Branches

O projeto utiliza o seguinte modelo de GitFlow:

```
Feature/Melhoria → Develop → Release → Main → Build/Deploy
```

### Estrutura de Branches

#### 1. **main** (Produção)
- **Propósito**: Branch de produção estável
- **Deploy**: Automático para ambiente de produção
- **Proteção**: Requer Pull Request aprovado e testes passando
- **Apenas recebe merges de**: `release/*`
- **Não deve receber commits diretos**

#### 2. **develop** (Desenvolvimento)
- **Propósito**: Branch principal de desenvolvimento e integração
- **Deploy**: Automático para ambiente de staging/development
- **Proteção**: Requer Pull Request e testes passando
- **Recebe merges de**: `feature/*`, `bugfix/*`, `hotfix/*` (após correção em main)
- **Base para**: Criação de branches `feature/*` e `release/*`

#### 3. **release/** (Preparação para Produção)
- **Formato**: `release/v{major}.{minor}.{patch}` (ex: `release/v1.2.0`)
- **Propósito**: Preparação final antes do deploy em produção
- **Ciclo de vida**:
  1. Criada a partir de `develop` quando pronto para release
  2. Apenas bug fixes e ajustes de documentação são permitidos
  3. Após validação, merge em `main` e `develop`
  4. Tag de versão criada em `main`
  5. Branch deletada após merge completo

#### 4. **feature/** (Novas Funcionalidades)
- **Formato**: `feature/{ticket-id}-{descricao-curta}` (ex: `feature/EST-123-autenticacao-usuario`)
- **Propósito**: Desenvolvimento de novas funcionalidades
- **Base**: Sempre criada a partir de `develop`
- **Destino**: Merge de volta para `develop` via Pull Request
- **Ciclo de vida**: Deletada após merge aprovado

#### 5. **bugfix/** (Correções em Desenvolvimento)
- **Formato**: `bugfix/{ticket-id}-{descricao-curta}` (ex: `bugfix/EST-456-corrigir-validacao`)
- **Propósito**: Correção de bugs identificados em `develop`
- **Base**: Criada a partir de `develop`
- **Destino**: Merge de volta para `develop` via Pull Request
- **Ciclo de vida**: Deletada após merge aprovado

#### 6. **hotfix/** (Correções Urgentes em Produção)
- **Formato**: `hotfix/v{major}.{minor}.{patch+1}` (ex: `hotfix/v1.2.1`)
- **Propósito**: Correções urgentes em produção
- **Base**: Criada a partir de `main`
- **Destino**: Merge em `main` E `develop`
- **Tag**: Versão incrementada (patch) após merge em `main`
- **Ciclo de vida**: Deletada após merge completo

## Fluxo de Trabalho

### 1. Desenvolvimento de Nova Feature

```bash
# 1. Atualizar develop
git checkout develop
git pull origin develop

# 2. Criar branch de feature
git checkout -b feature/EST-123-nova-funcionalidade

# 3. Desenvolver e commitar
git add .
git commit -m "feat(scope): descrição da feature

Detalhes adicionais sobre a implementação.

Refs: EST-123"

# 4. Manter atualizado com develop
git fetch origin
git rebase origin/develop

# 5. Push da branch
git push origin feature/EST-123-nova-funcionalidade

# 6. Abrir Pull Request para develop
```

### 2. Criação de Release

```bash
# 1. Criar branch de release a partir de develop
git checkout develop
git pull origin develop
git checkout -b release/v1.2.0

# 2. Atualizar versão no projeto
# - Atualizar package.json/pyproject.toml
# - Atualizar CHANGELOG.md
# - Atualizar documentação

git add .
git commit -m "chore(release): prepare v1.2.0"

# 3. Push da branch
git push origin release/v1.2.0

# 4. Testes e validação final

# 5. Bug fixes se necessário (commits na release branch)
git commit -m "fix(release): corrigir bug X"

# 6. Merge em main via Pull Request
# 7. Merge em develop via Pull Request
# 8. Criar tag
git checkout main
git pull origin main
git tag -a v1.2.0 -m "Release v1.2.0"
git push origin v1.2.0

# 9. Deletar branch de release
git branch -d release/v1.2.0
git push origin --delete release/v1.2.0
```

### 3. Hotfix em Produção

```bash
# 1. Criar branch de hotfix a partir de main
git checkout main
git pull origin main
git checkout -b hotfix/v1.2.1

# 2. Corrigir o problema
git add .
git commit -m "fix(critical): corrigir problema urgente em produção

Descrição detalhada do problema e da correção.

Refs: EST-789"

# 3. Push da branch
git push origin hotfix/v1.2.1

# 4. Merge em main via Pull Request (deploy automático)
# 5. Merge em develop via Pull Request
# 6. Criar tag
git checkout main
git pull origin main
git tag -a v1.2.1 -m "Hotfix v1.2.1"
git push origin v1.2.1

# 7. Deletar branch de hotfix
git branch -d hotfix/v1.2.1
git push origin --delete hotfix/v1.2.1
```

## Convenções de Commits

Seguimos o padrão [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

### Types

- **feat**: Nova funcionalidade
- **fix**: Correção de bug
- **docs**: Apenas mudanças na documentação
- **style**: Mudanças que não afetam o código (espaços, formatação, etc)
- **refactor**: Mudança de código que não corrige bug nem adiciona feature
- **perf**: Mudança que melhora performance
- **test**: Adição ou correção de testes
- **chore**: Mudanças em ferramentas, configurações, dependências
- **ci**: Mudanças em arquivos de CI/CD
- **build**: Mudanças no sistema de build

### Exemplos

```bash
feat(auth): implementar autenticação JWT
fix(api): corrigir erro 500 no endpoint /users
docs(readme): atualizar instruções de instalação
refactor(database): otimizar consultas do repositório
chore(deps): atualizar dependências do projeto
ci(github): adicionar workflow de testes
```

## Pull Requests

### Requisitos para Merge

1. **Testes**: Todos os testes automatizados devem passar
2. **Code Review**: Pelo menos 1 aprovação de um revisor
3. **CI/CD**: Pipeline deve executar com sucesso
4. **Conflitos**: Não pode haver conflitos com branch de destino
5. **Convenções**: Seguir padrões de código do projeto

### Template de Pull Request

```markdown
## Descrição
Descrição clara e concisa das mudanças realizadas.

## Tipo de Mudança
- [ ] Bug fix (correção que resolve um problema)
- [ ] New feature (funcionalidade nova)
- [ ] Breaking change (mudança que quebra compatibilidade)
- [ ] Documentation update (atualização de documentação)

## Como Testar
Passos para testar as mudanças:
1. ...
2. ...

## Checklist
- [ ] Testes adicionados/atualizados
- [ ] Documentação atualizada
- [ ] Código segue padrões do projeto
- [ ] Commit messages seguem convenções
- [ ] Nenhum warning ou erro de lint

## Screenshots (se aplicável)

## Issues Relacionadas
Refs: #123, #456
```

## Proteção de Branches

### main
- ✅ Requer Pull Request
- ✅ Requer aprovação de code review (mínimo 1)
- ✅ Requer status checks passando
- ✅ Requer branch atualizada antes do merge
- ✅ Requer commits assinados
- ❌ Não permite force push
- ❌ Não permite delete

### develop
- ✅ Requer Pull Request
- ✅ Requer status checks passando
- ✅ Requer branch atualizada antes do merge
- ❌ Não permite force push
- ❌ Não permite delete

### release/*
- ✅ Requer Pull Request para merge em main/develop
- ✅ Requer status checks passando
- ❌ Não permite force push

## Ambientes e Deploys

### Automações de Deploy

| Branch | Ambiente | Trigger | Destino |
|--------|----------|---------|---------|
| `feature/*` | Nenhum | Manual (opcional) | Preview/Dev |
| `develop` | Development | Push automático | Dev/Staging |
| `release/*` | Staging | Push automático | Staging |
| `main` | Production | Push automático | Production |
| `hotfix/*` | Production (após merge) | Merge em main | Production |

### Backend (Cloud Run)

- **Development**: Deploy automático quando push em `develop`
- **Production**: Deploy automático quando push/merge em `main`
- Variáveis de ambiente configuradas por ambiente

### Frontend (Vercel)

- **Preview**: Deploy automático para cada Pull Request
- **Development**: Deploy automático quando push em `develop`
- **Production**: Deploy automático quando push/merge em `main`

## Versionamento Semântico

Seguimos [Semantic Versioning](https://semver.org/):

**MAJOR.MINOR.PATCH** (ex: 1.2.3)

- **MAJOR**: Mudanças incompatíveis na API
- **MINOR**: Funcionalidades novas mantendo compatibilidade
- **PATCH**: Correções de bugs mantendo compatibilidade

### Quando Incrementar

- **1.0.0 → 2.0.0**: Breaking changes (remoção de endpoints, mudança de contratos)
- **1.0.0 → 1.1.0**: Nova funcionalidade (novo endpoint, nova feature)
- **1.0.0 → 1.0.1**: Bug fix (correção que não muda comportamento esperado)

## Changelog

Manter `CHANGELOG.md` atualizado seguindo [Keep a Changelog](https://keepachangelog.com/):

```markdown
# Changelog

## [Unreleased]
### Added
- Nova funcionalidade X

### Changed
- Alteração em Y

### Fixed
- Correção de bug Z

## [1.2.0] - 2024-12-06
### Added
- Autenticação JWT implementada
- Endpoint de perfil de usuário

### Changed
- Melhorias na performance do RAG

### Fixed
- Correção no timeout do Redis
```

## Melhores Práticas

### ✅ Fazer

- Commits pequenos e atômicos
- Mensagens de commit descritivas
- Manter branches atualizadas com base (rebase)
- Deletar branches após merge
- Testar localmente antes de push
- Revisar próprio código antes de PR
- Adicionar testes para novas features
- Atualizar documentação quando necessário

### ❌ Evitar

- Commits diretos em `main` ou `develop`
- Commits com "WIP" ou mensagens genéricas
- Pull Requests muito grandes
- Deixar branches antigas abertas
- Force push em branches compartilhadas
- Merge sem aprovação
- Quebrar testes existentes
- Ignorar warnings de lint/type check

## Comandos Úteis

```bash
# Ver branches locais
git branch

# Ver branches remotas
git branch -r

# Ver todas as branches
git branch -a

# Deletar branch local
git branch -d feature/nome-branch

# Deletar branch remota
git push origin --delete feature/nome-branch

# Atualizar lista de branches remotas
git fetch -p

# Ver histórico de commits
git log --oneline --graph --all

# Ver diferenças entre branches
git diff develop..feature/nome-branch

# Rebase interativo (últimos 3 commits)
git rebase -i HEAD~3

# Atualizar branch com develop
git checkout feature/nome-branch
git rebase develop
```

## Referências

- [Git Flow](https://nvie.com/posts/a-successful-git-branching-model/)
- [GitHub Flow](https://guides.github.com/introduction/flow/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/)

## Suporte

Para dúvidas ou sugestões sobre o GitFlow, entre em contato com a equipe de desenvolvimento.
