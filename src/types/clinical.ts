export interface WoundAssessment {
  tissueType: 'necrotic' | 'slough' | 'granulation' | 'epithelial'
  infection: boolean
  moisture: 'dry' | 'moist' | 'wet' | 'macerated'
  edges: 'attached' | 'not_attached' | 'rolled'
  size: {
    length: number
    width: number
    depth?: number
  }
  location: string
  pain?: number // 0-10 scale
}

export interface PrescriptionRequest {
  assessment: WoundAssessment
  patientHistory?: string
  allergies?: string[]
}

export interface PrescriptionResponse {
  recommendations: CoverageRecommendation[]
  justification: string
  warnings?: string[]
  references: string[]
  timestamp: string
}

export interface CoverageRecommendation {
  product: string
  category: string
  frequency: string
  duration: string
  priority: 'primary' | 'alternative'
  rationale: string
}

export interface DifferentialDiagnosisRequest {
  symptoms: string[]
  location: string
  riskFactors: string[]
  photos?: string[] // base64 or URLs
}

export interface DifferentialDiagnosisResponse {
  primaryDiagnosis: string
  confidence: number
  differentialDiagnoses: Array<{
    diagnosis: string
    probability: number
    criteria: string[]
  }>
  recommendations: string[]
  references: string[]
}
