import { Component, OnInit } from '@angular/core';
import { DataService, DataItem } from './data.service';

@Component({
  selector: 'app-data-list',
  template: `
    <div class="container">
      <h2>Data List</h2>
      <ul class="data-list">
        <li *ngFor="let item of data" class="data-item">
          <h3>{{ item.name }}</h3>
          <p>{{ item.description }}</p>
          <button (click)="selectItem(item)">Select</button>
        </li>
      </ul>
      <div *ngIf="selectedItem" class="selected-item">
        <h3>Selected: {{ selectedItem.name }}</h3>
        <p>{{ selectedItem.description }}</p>
      </div>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
    }
    .data-list {
      list-style: none;
      padding: 0;
    }
    .data-item {
      border: 1px solid #ccc;
      margin: 10px 0;
      padding: 15px;
      border-radius: 4px;
    }
    .selected-item {
      margin-top: 20px;
      padding: 15px;
      background-color: #e7f3ff;
      border: 1px solid #007bff;
      border-radius: 4px;
    }
  `]
})
export class DataListComponent implements OnInit {
  data: DataItem[] = [];
  selectedItem: DataItem | null = null;

  constructor(private dataService: DataService) {}

  ngOnInit(): void {
    this.data = this.dataService.getData();
  }

  selectItem(item: DataItem): void {
    this.selectedItem = item;
  }
}