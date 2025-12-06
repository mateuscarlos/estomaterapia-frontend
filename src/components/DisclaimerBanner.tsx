'use client'

import { AlertTriangle } from 'lucide-react'

export function DisclaimerBanner() {
  return (
    <div className="alert-warning border-b border-warning-300">
      <div className="container mx-auto flex items-start gap-3 px-4 py-3">
        <AlertTriangle className="mt-0.5 h-5 w-5 flex-shrink-0" />
        <div className="flex-1">
          <p className="font-medium">Sistema de Apoio à Decisão - Uso Educacional</p>
          <p className="mt-1 text-sm">
            Esta ferramenta fornece recomendações baseadas em evidências, mas não substitui o
            julgamento clínico profissional. Sempre consulte protocolos institucionais e diretrizes
            do COFEN.
          </p>
        </div>
      </div>
    </div>
  )
}
