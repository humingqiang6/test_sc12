import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = '';

  private httpOptions = {
    headers: new HttpHeaders({
      'Content-Type': 'application/json'
    })
  };

  constructor(private http: HttpClient) { }

  /**
   * Generic GET request
   * @param endpoint API endpoint to fetch
   * @returns Observable of the response
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.get<T>(url, this.httpOptions);
  }

  /**
   * Generic POST request
   * @param endpoint API endpoint to post to
   * @param data Data to send in the request body
   * @returns Observable of the response
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.post<T>(url, data, this.httpOptions);
  }

  /**
   * Generic PUT request
   * @param endpoint API endpoint to put to
   * @param data Data to send in the request body
   * @returns Observable of the response
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.put<T>(url, data, this.httpOptions);
  }

  /**
   * Generic DELETE request
   * @param endpoint API endpoint to delete
   * @returns Observable of the response
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.delete<T>(url, this.httpOptions);
  }

  /**
   * Set base URL for all requests
   * @param baseUrl Base URL to use for requests
   */
  setBaseUrl(baseUrl: string): void {
    this.baseUrl = baseUrl;
  }
}