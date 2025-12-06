'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/contexts/AuthContext';

interface ProtectedRouteProps {
  children: React.ReactNode;
  requiredProfile?: string[];
}

export default function ProtectedRoute({ 
  children, 
  requiredProfile 
}: ProtectedRouteProps) {
  const { user, isAuthenticated, isLoading } = useAuth();
  const router = useRouter();

  useEffect(() => {
    if (!isLoading) {
      if (!isAuthenticated) {
        // Redireciona para login se não autenticado
        router.push('/login');
      } else if (requiredProfile && user) {
        // Verifica se o perfil do usuário está autorizado
        if (!requiredProfile.includes(user.profile)) {
          router.push('/dashboard'); // Redireciona para dashboard se não autorizado
        }
      }
    }
  }, [isAuthenticated, isLoading, user, requiredProfile, router]);

  // Mostra loading enquanto verifica autenticação
  if (isLoading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gray-50">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary-600 mx-auto"></div>
          <p className="mt-4 text-gray-600">Carregando...</p>
        </div>
      </div>
    );
  }

  // Não renderiza nada se não autenticado (vai redirecionar)
  if (!isAuthenticated) {
    return null;
  }

  // Verifica autorização de perfil
  if (requiredProfile && user && !requiredProfile.includes(user.profile)) {
    return null;
  }

  return <>{children}</>;
}
