import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id?: number;
  username: string;
  email: string;
  token?: string;
}

@Injectable({
  providedIn: 'root'
})
export class RfkvzzoacyService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario autenticado en localStorage al iniciar
    this.checkStoredAuth();
  }

  /**
   * Verifica si hay datos de autenticación almacenados
   */
  private checkStoredAuth(): void {
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      const user = JSON.parse(storedUser);
      this.currentUserSubject.next(user);
      this.isAuthenticatedSubject.next(true);
    }
  }

  /**
   * Iniciar sesión
   */
  login(username: string, password: string): Observable<any> {
    // Simulación de llamada a API
    return new Observable(observer => {
      // Aquí normalmente iría la lógica para autenticar con un backend
      setTimeout(() => {
        if (username && password) { // Validación simple para ejemplo
          const user: User = {
            username: username,
            email: `${username}@example.com`,
            token: 'fake-jwt-token'
          };
          
          // Almacenar usuario en localStorage
          localStorage.setItem('currentUser', JSON.stringify(user));
          
          // Actualizar estado del servicio
          this.currentUserSubject.next(user);
          this.isAuthenticatedSubject.next(true);
          
          observer.next({ success: true, user });
          observer.complete();
        } else {
          observer.error({ error: 'Credenciales inválidas' });
        }
      }, 1000);
    });
  }

  /**
   * Cerrar sesión
   */
  logout(): void {
    // Eliminar datos de autenticación
    localStorage.removeItem('currentUser');
    
    // Actualizar estado del servicio
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
  }

  /**
   * Registrar un nuevo usuario
   */
  register(username: string, email: string, password: string): Observable<any> {
    return new Observable(observer => {
      // Simulación de registro
      setTimeout(() => {
        if (username && email && password) {
          const user: User = {
            username: username,
            email: email,
            token: 'fake-jwt-token'
          };
          
          // En una aplicación real, aquí se enviarían los datos al servidor
          observer.next({ success: true, user });
          observer.complete();
        } else {
          observer.error({ error: 'Datos incompletos' });
        }
      }, 1000);
    });
  }

  /**
   * Verificar si el usuario está autenticado
   */
  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }

  /**
   * Obtener el usuario actual
   */
  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  /**
   * Actualizar información del usuario
   */
  updateCurrentUser(user: User): void {
    // Actualizar el usuario en localStorage
    localStorage.setItem('currentUser', JSON.stringify(user));
    
    // Actualizar estado del servicio
    this.currentUserSubject.next(user);
  }

  /**
   * Verificar si hay un token válido
   */
  hasValidToken(): boolean {
    const user = this.getCurrentUser();
    return !!user?.token;
  }
}