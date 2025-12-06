export type UserProfile = 
  | 'nurse_specialist'
  | 'general_nurse'
  | 'student'
  | 'researcher'

export interface User {
  id: string
  name: string
  email: string
  profile: UserProfile
  institution?: string
  createdAt: string
}

export interface Session {
  sessionId: string
  userId: string
  expiresAt: string
}

export interface LoginRequest {
  email: string
  password: string
}

export interface LoginResponse {
  user: User
  token: string
  expiresIn: number
}
