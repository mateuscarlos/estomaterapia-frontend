# Script para Configurar GitHub Secrets - Frontend e Backend
# Execute este script após obter o VERCEL_TOKEN manualmente

Write-Host "🔐 Configuração de GitHub Secrets para CI/CD" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# ============================================
# INFORMAÇÕES COLETADAS
# ============================================

$VERCEL_ORG_ID = "team_BtihbvoqM9M0giKpDBTA98OL"
$VERCEL_PROJECT_ID = "prj_aFrmKy1qG6ZsFoFqJK3cCnOxn77C"
$NEXT_PUBLIC_API_URL = "https://estomaterapia-backend-417725422090.southamerica-east1.run.app"
$FRONTEND_URL = "https://agentes-estomaterapia.vercel.app"
$GCP_PROJECT_ID = "estomaterapia-ai"

Write-Host "📋 Informações coletadas:" -ForegroundColor Yellow
Write-Host "  VERCEL_ORG_ID: $VERCEL_ORG_ID" -ForegroundColor White
Write-Host "  VERCEL_PROJECT_ID: $VERCEL_PROJECT_ID" -ForegroundColor White
Write-Host "  NEXT_PUBLIC_API_URL: $NEXT_PUBLIC_API_URL" -ForegroundColor White
Write-Host "  FRONTEND_URL: $FRONTEND_URL" -ForegroundColor White
Write-Host "  GCP_PROJECT_ID: $GCP_PROJECT_ID" -ForegroundColor White
Write-Host ""

# ============================================
# FRONTEND SECRETS
# ============================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CONFIGURANDO FRONTEND SECRETS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "⚠️  ATENÇÃO: Você precisa criar o VERCEL_TOKEN manualmente" -ForegroundColor Yellow
Write-Host "   1. Acesse: https://vercel.com/account/tokens" -ForegroundColor White
Write-Host "   2. Clique em 'Create Token'" -ForegroundColor White
Write-Host "   3. Nome sugerido: 'GitHub Actions CI/CD'" -ForegroundColor White
Write-Host "   4. Scope: Full Account" -ForegroundColor White
Write-Host "   5. Copie o token gerado" -ForegroundColor White
Write-Host ""

$vercelToken = Read-Host "Cole o VERCEL_TOKEN aqui (ou pressione Enter para pular)"

if ($vercelToken) {
    Write-Host ""
    Write-Host "📝 Configurando secrets do frontend..." -ForegroundColor Yellow
    
    # VERCEL_TOKEN
    echo $vercelToken | gh secret set VERCEL_TOKEN --repo mateuscarlos/estomaterapia-frontend
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ VERCEL_TOKEN configurado" -ForegroundColor Green
    } else {
        Write-Host "❌ Erro ao configurar VERCEL_TOKEN" -ForegroundColor Red
    }
    
    # VERCEL_ORG_ID
    echo $VERCEL_ORG_ID | gh secret set VERCEL_ORG_ID --repo mateuscarlos/estomaterapia-frontend
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ VERCEL_ORG_ID configurado" -ForegroundColor Green
    } else {
        Write-Host "❌ Erro ao configurar VERCEL_ORG_ID" -ForegroundColor Red
    }
    
    # VERCEL_PROJECT_ID
    echo $VERCEL_PROJECT_ID | gh secret set VERCEL_PROJECT_ID --repo mateuscarlos/estomaterapia-frontend
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ VERCEL_PROJECT_ID configurado" -ForegroundColor Green
    } else {
        Write-Host "❌ Erro ao configurar VERCEL_PROJECT_ID" -ForegroundColor Red
    }
    
    # NEXT_PUBLIC_API_URL
    echo $NEXT_PUBLIC_API_URL | gh secret set NEXT_PUBLIC_API_URL --repo mateuscarlos/estomaterapia-frontend
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ NEXT_PUBLIC_API_URL configurado" -ForegroundColor Green
    } else {
        Write-Host "❌ Erro ao configurar NEXT_PUBLIC_API_URL" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "✅ Frontend secrets configurados com sucesso!" -ForegroundColor Green
} else {
    Write-Host "⏭️  Pulando configuração do frontend" -ForegroundColor Yellow
}

Write-Host ""

# ============================================
# BACKEND SECRETS
# ============================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CONFIGURANDO BACKEND SECRETS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "📝 Os seguintes secrets já devem estar configurados:" -ForegroundColor Yellow
Write-Host "  ✅ GCP_PROJECT_ID (já configurado)" -ForegroundColor White
Write-Host "  ⏳ GCP_SA_KEY (precisa ser criado)" -ForegroundColor White
Write-Host ""

# GCP_PROJECT_ID (já está configurado, mas vamos garantir)
Write-Host "📝 Configurando GCP_PROJECT_ID..." -ForegroundColor Yellow
echo $GCP_PROJECT_ID | gh secret set GCP_PROJECT_ID --repo mateuscarlos/estomaterapia-backend
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ GCP_PROJECT_ID configurado" -ForegroundColor Green
} else {
    Write-Host "❌ Erro ao configurar GCP_PROJECT_ID" -ForegroundColor Red
}

# FRONTEND_URL
Write-Host "📝 Configurando FRONTEND_URL..." -ForegroundColor Yellow
echo $FRONTEND_URL | gh secret set FRONTEND_URL --repo mateuscarlos/estomaterapia-backend
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ FRONTEND_URL configurado" -ForegroundColor Green
} else {
    Write-Host "❌ Erro ao configurar FRONTEND_URL" -ForegroundColor Red
}

Write-Host ""
Write-Host "⚠️  GCP_SA_KEY ainda precisa ser configurado manualmente" -ForegroundColor Yellow
Write-Host "   Para criar, execute: ./setup-service-account.ps1" -ForegroundColor White
Write-Host "   Ou siga as instruções em FASE4_CHECKLIST.md" -ForegroundColor White

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VERIFICANDO SECRETS CONFIGURADOS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "📋 Frontend secrets:" -ForegroundColor Yellow
gh secret list --repo mateuscarlos/estomaterapia-frontend

Write-Host ""
Write-Host "📋 Backend secrets:" -ForegroundColor Yellow
gh secret list --repo mateuscarlos/estomaterapia-backend

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "RESUMO" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "✅ Frontend:" -ForegroundColor Green
Write-Host "   - VERCEL_TOKEN" -ForegroundColor White
Write-Host "   - VERCEL_ORG_ID" -ForegroundColor White
Write-Host "   - VERCEL_PROJECT_ID" -ForegroundColor White
Write-Host "   - NEXT_PUBLIC_API_URL" -ForegroundColor White
Write-Host ""

Write-Host "✅ Backend:" -ForegroundColor Green
Write-Host "   - GCP_PROJECT_ID" -ForegroundColor White
Write-Host "   - FRONTEND_URL" -ForegroundColor White
Write-Host ""

Write-Host "⏳ Pendente:" -ForegroundColor Yellow
Write-Host "   - GCP_SA_KEY (backend) - Execute setup-service-account.ps1" -ForegroundColor White
Write-Host ""

Write-Host "🎉 Configuração concluída!" -ForegroundColor Green
Write-Host ""
Write-Host "Próximos passos:" -ForegroundColor Yellow
Write-Host "1. Configure GCP_SA_KEY executando: cd ../estomaterapia-backend; ./setup-service-account.ps1" -ForegroundColor White
Write-Host "2. Crie workflows de CI/CD em .github/workflows/" -ForegroundColor White
Write-Host "3. Faça um push para testar o CI/CD" -ForegroundColor White
