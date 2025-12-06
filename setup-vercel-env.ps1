# Script para configurar Environment Variables no Vercel

Write-Host "🚀 Configurando Environment Variables no Vercel" -ForegroundColor Cyan
Write-Host ""

$API_URL = "https://estomaterapia-backend-417725422090.southamerica-east1.run.app"

# Função para adicionar variável
function Add-VercelEnv {
    param(
        [string]$Name,
        [string]$Value,
        [string]$Environment
    )
    
    Write-Host "📝 Adicionando $Name para $Environment..." -ForegroundColor Yellow
    
    # Usar echo para passar o valor via stdin
    echo $Value | npx vercel env add $Name $Environment
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ $Name configurado com sucesso" -ForegroundColor Green
    } else {
        Write-Host "❌ Erro ao configurar $Name" -ForegroundColor Red
    }
    Write-Host ""
}

# Configurar variáveis de produção
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CONFIGURANDO PRODUCTION" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Add-VercelEnv "NEXT_PUBLIC_API_URL" $API_URL "production"
Add-VercelEnv "NEXT_PUBLIC_PILOT_MODE" "false" "production"
Add-VercelEnv "NEXT_PUBLIC_PREMIUM_FEATURES" "false" "production"
Add-VercelEnv "NEXT_PUBLIC_APP_NAME" "Estomaterapia" "production"
Add-VercelEnv "NEXT_PUBLIC_APP_VERSION" "1.0.0" "production"
Add-VercelEnv "NEXT_PUBLIC_PWA_ENABLED" "true" "production"

# Configurar variáveis de preview
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CONFIGURANDO PREVIEW" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Add-VercelEnv "NEXT_PUBLIC_API_URL" $API_URL "preview"
Add-VercelEnv "NEXT_PUBLIC_PILOT_MODE" "true" "preview"
Add-VercelEnv "NEXT_PUBLIC_PREMIUM_FEATURES" "false" "preview"
Add-VercelEnv "NEXT_PUBLIC_APP_NAME" "Estomaterapia" "preview"
Add-VercelEnv "NEXT_PUBLIC_APP_VERSION" "1.0.0" "preview"
Add-VercelEnv "NEXT_PUBLIC_PWA_ENABLED" "true" "preview"

# Listar variáveis configuradas
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VARIÁVEIS CONFIGURADAS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

npx vercel env ls

Write-Host ""
Write-Host "✅ Configuração concluída!" -ForegroundColor Green
Write-Host ""
Write-Host "Próximos passos:" -ForegroundColor Yellow
Write-Host "1. Fazer deploy: npx vercel --prod" -ForegroundColor White
Write-Host "2. Verificar URL: npx vercel ls" -ForegroundColor White
Write-Host "3. Atualizar CORS no backend" -ForegroundColor White
