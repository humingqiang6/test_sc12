import { Injectable } from '@angular/core';

export interface DataItem {
  id: number;
  name: string;
  description: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private data: DataItem[] = [
    { id: 1, name: 'Item 1', description: 'Description for item 1' },
    { id: 2, name: 'Item 2', description: 'Description for item 2' },
    { id: 3, name: 'Item 3', description: 'Description for item 3' }
  ];

  getData(): DataItem[] {
    return this.data;
  }

  getDataById(id: number): DataItem | undefined {
    return this.data.find(item => item.id === id);
  }

  addItem(item: DataItem): void {
    this.data.push(item);
  }
}