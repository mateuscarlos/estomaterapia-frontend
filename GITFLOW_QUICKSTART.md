# GitFlow - Guia de Início Rápido

Este é um guia prático e rápido para começar a usar o GitFlow no projeto Estomaterapia.

## 📋 Pré-requisitos

- Git instalado
- Node.js e npm instalados
- Acesso ao repositório
- Branches `main` e `develop` criadas

## 🚀 Setup Inicial

### 1. Clone e Configure o Repositório

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/estomaterapia-frontend.git
cd estomaterapia-frontend

# Configure seu nome e email
git config user.name "Seu Nome"
git config user.email "seu.email@example.com"

# Instale dependências
npm install

# Verifique as branches disponíveis
git branch -a
```

### 2. Certifique-se de ter as branches principais

```bash
# Atualizar referências
git fetch origin

# Verificar branches
git branch -a

# Deve mostrar:
# * main
#   develop
#   remotes/origin/main
#   remotes/origin/develop
```

Se `develop` não existir:

```bash
git checkout -b develop
git push -u origin develop
```

## 🔄 Fluxo de Trabalho Diário

### Cenário 1: Nova Feature

```bash
# 1. Atualizar develop
git checkout develop
git pull origin develop

# 2. Criar branch de feature
git checkout -b feature/EST-123-dashboard-page

# 3. Desenvolver
# ... faça suas alterações ...

# 4. Testar localmente
npm run dev

# 5. Commit
git add .
git commit -m "feat(dashboard): criar página inicial do dashboard

Adiciona componentes principais e layout base.

Refs: EST-123"

# 6. Push
git push origin feature/EST-123-dashboard-page

# 7. Abrir Pull Request no GitHub
# Vá para GitHub e crie PR: feature/EST-123-dashboard-page -> develop
```

### Cenário 2: Correção de Bug em Desenvolvimento

```bash
# 1. Atualizar develop
git checkout develop
git pull origin develop

# 2. Criar branch de bugfix
git checkout -b bugfix/EST-456-fix-form-validation

# 3. Corrigir
# ... faça as correções ...

# 4. Commit
git add .
git commit -m "fix(forms): corrigir validação de formulário

Corrige validação que não estava checando campos obrigatórios.

Fixes: EST-456"

# 5. Push e PR
git push origin bugfix/EST-456-fix-form-validation
# Abrir PR: bugfix/EST-456-fix-form-validation -> develop
```

### Cenário 3: Preparar Release

```bash
# 1. Criar branch de release a partir de develop
git checkout develop
git pull origin develop
git checkout -b release/v1.2.0

# 2. Atualizar versão
# Editar package.json
# Atualizar CHANGELOG.md

# 3. Commit
git add .
git commit -m "chore(release): prepare v1.2.0

- Update version to 1.2.0
- Update CHANGELOG.md"

# 4. Push
git push origin release/v1.2.0

# 5. Testes finais e bug fixes (se necessário)
npm run build
npm run lint
# ... corrigir problemas ...
git commit -m "fix(release): corrigir problema X"

# 6. Abrir 2 Pull Requests:
# - release/v1.2.0 -> main (para produção)
# - release/v1.2.0 -> develop (para sincronizar)

# 7. Após merge em main, criar tag
git checkout main
git pull origin main
git tag -a v1.2.0 -m "Release v1.2.0"
git push origin v1.2.0

# 8. Deletar branch de release
git branch -d release/v1.2.0
git push origin --delete release/v1.2.0
```

### Cenário 4: Hotfix em Produção

```bash
# 1. Criar branch de hotfix a partir de main
git checkout main
git pull origin main
git checkout -b hotfix/v1.2.1

# 2. Corrigir problema urgente
# ... fazer correções ...

# 3. Commit
git add .
git commit -m "fix(critical): corrigir erro de autenticação

Corrige problema que impedia login em alguns casos.

Fixes: EST-789"

# 4. Push
git push origin hotfix/v1.2.1

# 5. Abrir 2 Pull Requests:
# - hotfix/v1.2.1 -> main (deploy imediato)
# - hotfix/v1.2.1 -> develop (sincronizar correção)

# 6. Após merge em main, criar tag
git checkout main
git pull origin main
git tag -a v1.2.1 -m "Hotfix v1.2.1"
git push origin v1.2.1

# 7. Deletar branch
git branch -d hotfix/v1.2.1
git push origin --delete hotfix/v1.2.1
```

## 📝 Formato de Commits

### Estrutura

```
<type>(<scope>): <subject>

[optional body]

[optional footer]
```

### Types Comuns

| Type | Quando Usar | Exemplo |
|------|-------------|---------|
| `feat` | Nova funcionalidade | `feat(dashboard): add metrics widget` |
| `fix` | Correção de bug | `fix(form): correct validation logic` |
| `docs` | Apenas documentação | `docs(readme): update setup guide` |
| `style` | Estilos/formatação | `style(button): adjust padding` |
| `refactor` | Refatoração | `refactor(api): simplify data fetching` |
| `test` | Testes | `test(login): add unit tests` |
| `chore` | Manutenção | `chore(deps): update next.js` |

### Exemplos Completos

```bash
# Feature simples
git commit -m "feat(users): add user profile component"

# Fix com descrição
git commit -m "fix(auth): prevent infinite redirect loop

The auth middleware was redirecting authenticated users incorrectly,
causing an infinite loop.

Fixes: EST-123"

# Breaking change
git commit -m "feat(api): update API client for new endpoints

BREAKING CHANGE: The API client methods now return Promises instead
of callbacks. Update all API calls accordingly.

Refs: EST-456"
```

## 🎯 Comandos Úteis

### Atualizar sua branch com develop

```bash
# Método 1: Rebase (recomendado para features não compartilhadas)
git checkout feature/minha-feature
git fetch origin
git rebase origin/develop

# Se houver conflitos:
# 1. Resolver conflitos nos arquivos
# 2. git add <arquivos-resolvidos>
# 3. git rebase --continue

# Método 2: Merge (para branches compartilhadas)
git checkout feature/minha-feature
git merge origin/develop
```

### Comandos de Desenvolvimento

```bash
# Rodar em desenvolvimento
npm run dev

# Build
npm run build

# Lint
npm run lint

# Lint e corrigir automaticamente
npm run lint:fix

# Type check
npm run type-check

# Formatar código
npm run format
```

### Desfazer Mudanças

```bash
# Desfazer mudanças não commitadas
git checkout -- arquivo.tsx

# Desfazer último commit (manter mudanças)
git reset --soft HEAD~1

# Desfazer último commit (descartar mudanças)
git reset --hard HEAD~1

# Desfazer commit já enviado (criar novo commit reverso)
git revert <commit-hash>
```

### Visualizar Histórico

```bash
# Ver log formatado
git log --oneline --graph --all

# Ver mudanças entre branches
git diff develop..feature/minha-feature

# Ver arquivos modificados
git status
```

### Limpeza de Branches

```bash
# Ver branches locais
git branch

# Ver branches remotas
git branch -r

# Deletar branch local
git branch -d feature/minha-feature

# Deletar branch remota
git push origin --delete feature/minha-feature

# Limpar branches remotas deletadas
git fetch -p
```

## 🚦 Checklist Antes de Abrir PR

- [ ] Branch atualizada com develop/main
- [ ] `npm run build` executado com sucesso
- [ ] `npm run lint` sem erros
- [ ] `npm run type-check` sem erros
- [ ] Código testado no navegador
- [ ] Sem conflitos
- [ ] Commit messages seguem convenção
- [ ] Documentação atualizada (se necessário)
- [ ] CHANGELOG.md atualizado (para releases)

## 🆘 Troubleshooting

### "Minha branch está desatualizada"

```bash
git checkout sua-branch
git fetch origin
git rebase origin/develop
git push --force-with-lease
```

### "Commitei na branch errada"

```bash
# Mover commit para nova branch
git branch nova-branch
git reset --hard HEAD~1
git checkout nova-branch
```

### "Quero mudar mensagem do último commit"

```bash
git commit --amend -m "nova mensagem"
git push --force-with-lease
```

### "Erro de lint bloqueando commit"

```bash
# Corrigir automaticamente
npm run lint:fix

# Se não funcionar, corrigir manualmente os erros apontados
npm run lint
```

### "Erro de build no CI/CD"

```bash
# Rodar build localmente primeiro
npm run build

# Verificar errors de TypeScript
npm run type-check

# Se tudo passar, commit e push
```

## 📚 Recursos Adicionais

- [GITFLOW.md](./GITFLOW.md) - Documentação completa
- [BRANCH_PROTECTION.md](./BRANCH_PROTECTION.md) - Configuração de proteções
- [Conventional Commits](https://www.conventionalcommits.org/) - Padrão de commits
- [Git Cheat Sheet](https://education.github.com/git-cheat-sheet-education.pdf)

## 🎓 Dicas

1. **Commits pequenos e frequentes**: É melhor fazer vários commits pequenos do que um grande
2. **Mensagens descritivas**: Explique o "porquê", não apenas o "o quê"
3. **Teste no navegador**: Sempre teste visualmente no browser antes de commitar
4. **Run lint antes de commit**: `npm run lint` para evitar erros no CI
5. **Type check**: `npm run type-check` para garantir TypeScript correto
6. **Force push com cuidado**: Use `--force-with-lease` em vez de `--force`
7. **Sempre pull antes de push**: Evita conflitos

## 🔗 Links Rápidos

- GitHub: [https://github.com/seu-usuario/estomaterapia-frontend](https://github.com/seu-usuario/estomaterapia-frontend)
- CI/CD: [https://github.com/seu-usuario/estomaterapia-frontend/actions](https://github.com/seu-usuario/estomaterapia-frontend/actions)
- Vercel: [https://vercel.com/dashboard](https://vercel.com/dashboard)
- Boards: [https://github.com/seu-usuario/estomaterapia-frontend/projects](https://github.com/seu-usuario/estomaterapia-frontend/projects)
