/**
 * Tipo que representa una respuesta estándar de una API
 */
export type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Mensaje descriptivo sobre el resultado
   */
  message?: string;
  
  /**
   * Código de estado HTTP
   */
  statusCode?: number;
  
  /**
   * Error que ocurrió, si es que hubo alguno
   */
  error?: {
    code?: string;
    message: string;
    details?: any;
  };
  
  /**
   * Timestamp de cuando se generó la respuesta
   */
  timestamp?: string;
};