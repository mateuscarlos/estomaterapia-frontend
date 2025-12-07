# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto segue [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [Unreleased]

### Added
- GitFlow implementado seguindo modelo Feature → Develop → Release → Main → Deploy
- Documentação completa do GitFlow (GITFLOW.md)
- Guia de início rápido (GITFLOW_QUICKSTART.md)
- Template de Pull Request
- Guia de configuração de branch protection
- Workflows CI/CD atualizados com deploy automático por ambiente

### Changed
- Workflows GitHub Actions agora suportam branches develop, release/* e main
- Deploy automático separado para staging (develop/release) e production (main)
- Estrutura de branches atualizada para seguir GitFlow

## [1.0.0] - YYYY-MM-DD

### Added
- Implementação inicial do sistema
- Interface de autenticação (login/registro)
- Dashboard principal
- Integração com API backend
- Sistema de chat com IA
- Componentes UI reutilizáveis
- Modo piloto e feature flags
- Deploy automático via Vercel

### Changed
- Interface responsiva para mobile
- Melhorias de acessibilidade

### Security
- Autenticação segura com JWT
- Proteção de rotas privadas
- Validação de formulários
