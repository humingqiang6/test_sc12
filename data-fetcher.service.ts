import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetcherService {
  private baseUrl = '';

  constructor(private http: HttpClient) { }

  /**
   * Method to make GET request
   * @param endpoint API endpoint to fetch data from
   * @returns Observable of the response
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Method to make POST request
   * @param endpoint API endpoint to send data to
   * @param data Data to send in the request body
   * @returns Observable of the response
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.post<T>(url, data);
  }

  /**
   * Method to make PUT request
   * @param endpoint API endpoint to update data at
   * @param data Data to send in the request body
   * @returns Observable of the response
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.put<T>(url, data);
  }

  /**
   * Method to make DELETE request
   * @param endpoint API endpoint to delete data from
   * @returns Observable of the response
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Method to make request with custom headers
   * @param endpoint API endpoint to make request to
   * @param headers Custom headers to include in the request
   * @returns Observable of the response
   */
  getDataWithHeaders<T>(endpoint: string, headers: HttpHeaders): Observable<T> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.get<T>(url, { headers });
  }
}