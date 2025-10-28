import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataModel {
  id: number;
  title: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  constructor(private http: HttpClient) { }

  getData(): Observable<DataModel[]> {
    return this.http.get<DataModel[]>(this.apiUrl);
  }

  getDataById(id: number): Observable<DataModel> {
    return this.http.get<DataModel>(`${this.apiUrl}/${id}`);
  }

  postData(data: Omit<DataModel, 'id'>): Observable<DataModel> {
    return this.http.post<DataModel>(this.apiUrl, data);
  }
}