/**
 * Tipo genérico para una respuesta de API
 */
type ApiResponse<T = any> = {
  // Estado de la respuesta (éxito o error)
  success: boolean;
  
  // Código de estado HTTP
  statusCode: number;
  
  // Mensaje descriptivo
  message: string;
  
  // Datos de la respuesta (puede ser nulo si hay error)
  data?: T | null;
  
  // Error detallado (opcional, para respuestas de error)
  error?: {
    code: string;
    message: string;
    details?: any;
  };
  
  // Timestamp de la respuesta
  timestamp: string;
};

// Ejemplo de uso con tipo específico
type User = {
  id: number;
  name: string;
  email: string;
};

type UserApiResponse = ApiResponse<User>;
type UsersApiResponse = ApiResponse<User[]>;

export type { ApiResponse, UserApiResponse, UsersApiResponse };