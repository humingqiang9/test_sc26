/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Código de estado HTTP
   */
  status: number;
  
  /**
   * Mensaje descriptivo de la respuesta
   */
  message: string;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Errores en caso de que la solicitud haya fallado
   */
  errors?: Array<{
    field?: string;
    message: string;
  }>;
  
  /**
   * Timestamp de cuando se generó la respuesta
   */
  timestamp: string;
  
  /**
   * Identificador único de la solicitud (opcional)
   */
  requestId?: string;
};

export type { ApiResponse };