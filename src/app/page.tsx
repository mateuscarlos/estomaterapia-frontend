import Link from 'next/link'
import { Activity, Shield, Brain, FileText } from 'lucide-react'
import { DisclaimerBanner } from '@/components/DisclaimerBanner'

export default function HomePage() {
  return (
    <div className="min-h-screen bg-gradient-to-br from-primary-50 via-white to-secondary-50">
      <DisclaimerBanner />
      
      {/* Header */}
      <header className="border-b border-gray-200 bg-white/80 backdrop-blur-sm">
        <div className="container mx-auto px-4 py-4">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-2">
              <Activity className="h-8 w-8 text-primary-600" />
              <h1 className="text-2xl font-bold text-gray-900">Estomaterapia</h1>
            </div>
            <nav className="flex gap-4">
              <Link href="/login" className="btn-outline btn-sm">
                Entrar
              </Link>
            </nav>
          </div>
        </div>
      </header>

      {/* Hero Section */}
      <section className="container mx-auto px-4 py-20">
        <div className="mx-auto max-w-4xl text-center">
          <h2 className="mb-6 text-5xl font-bold text-gray-900">
            Sistema de Apoio à Decisão Clínica
            <span className="block text-primary-600">para Estomaterapeutas</span>
          </h2>
          <p className="mb-8 text-xl text-gray-600">
            Assistente inteligente baseado em IA para avaliação de feridas, prescrição de coberturas
            e diagnóstico diferencial, fundamentado em evidências brasileiras oficiais.
          </p>
          <div className="flex flex-wrap justify-center gap-4">
            <Link href="/login" className="btn-primary btn-lg">
              Começar Agora
            </Link>
            <Link href="#features" className="btn-outline btn-lg">
              Saiba Mais
            </Link>
          </div>
        </div>
      </section>

      {/* Features */}
      <section id="features" className="container mx-auto px-4 py-16">
        <div className="grid gap-8 md:grid-cols-2 lg:grid-cols-4">
          <FeatureCard
            icon={<Activity className="h-8 w-8" />}
            title="Avaliação TIME/TIMERS"
            description="Classificação automática de feridas seguindo metodologia internacional validada"
          />
          <FeatureCard
            icon={<FileText className="h-8 w-8" />}
            title="Prescrição de Coberturas"
            description="Recomendações baseadas em COFEN 787/2025 e protocolos nacionais"
          />
          <FeatureCard
            icon={<Brain className="h-8 w-8" />}
            title="Diagnóstico Diferencial"
            description="Distinção entre LPP e DAI usando classificação GLOBIAD"
          />
          <FeatureCard
            icon={<Shield className="h-8 w-8" />}
            title="Compliance Regulatório"
            description="Fundamentado em ANVISA, COFEN e Ministério da Saúde"
          />
        </div>
      </section>

      {/* Clinical Standards */}
      <section className="bg-white py-16">
        <div className="container mx-auto px-4">
          <h3 className="mb-8 text-center text-3xl font-bold text-gray-900">
            Fundamentação Legal e Científica
          </h3>
          <div className="grid gap-6 md:grid-cols-3">
            <StandardCard
              title="COFEN 787/2025"
              description="Competência legal para prescrição de coberturas por enfermeiros"
            />
            <StandardCard
              title="ANVISA NT 05/2023"
              description="Diretrizes nacionais para prevenção de lesões por pressão"
            />
            <StandardCard
              title="TIME/TIMERS"
              description="Metodologia internacional de avaliação de feridas"
            />
          </div>
        </div>
      </section>

      {/* CTA */}
      <section className="bg-primary-600 py-16 text-white">
        <div className="container mx-auto px-4 text-center">
          <h3 className="mb-4 text-3xl font-bold">Pronto para começar?</h3>
          <p className="mb-8 text-xl text-primary-100">
            Junte-se aos profissionais de saúde que já utilizam nossa plataforma
          </p>
          <Link href="/login" className="btn-lg inline-flex bg-white text-primary-600 hover:bg-gray-100">
            Criar Conta Gratuita
          </Link>
        </div>
      </section>

      {/* Footer */}
      <footer className="border-t border-gray-200 bg-white py-8">
        <div className="container mx-auto px-4 text-center text-gray-600">
          <p className="mb-2">
            <strong className="text-error-600">⚠️ Importante:</strong> Este sistema é uma ferramenta de
            apoio à decisão clínica, não substitui o julgamento profissional.
          </p>
          <p className="text-sm">
            © 2025 Estomaterapia. Todos os direitos reservados. | Apache 2.0 License
          </p>
        </div>
      </footer>
    </div>
  )
}

function FeatureCard({
  icon,
  title,
  description,
}: {
  icon: React.ReactNode
  title: string
  description: string
}) {
  return (
    <div className="card hover:shadow-md transition-shadow">
      <div className="mb-4 text-primary-600">{icon}</div>
      <h4 className="mb-2 text-xl font-semibold text-gray-900">{title}</h4>
      <p className="text-gray-600">{description}</p>
    </div>
  )
}

function StandardCard({ title, description }: { title: string; description: string }) {
  return (
    <div className="card">
      <h4 className="mb-2 text-lg font-semibold text-primary-600">{title}</h4>
      <p className="text-gray-600">{description}</p>
    </div>
  )
}
