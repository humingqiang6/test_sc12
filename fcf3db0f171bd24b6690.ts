// Angular Module with Components and Services
import { Component, Injectable, NgModule, OnInit } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

// Data model interface
export interface DataItem {
  id: number;
  name: string;
  description: string;
}

// Service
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

// Component 1: Data List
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

// Component 2: Add Item
@Component({
  selector: 'app-add-item',
  template: `
    <div class="container">
      <h2>Add New Item</h2>
      <form (ngSubmit)="onSubmit()" #itemForm="ngForm">
        <div class="form-group">
          <label for="name">Name:</label>
          <input 
            type="text" 
            id="name" 
            name="name" 
            [(ngModel)]="newItem.name" 
            required
            class="form-control">
        </div>
        
        <div class="form-group">
          <label for="description">Description:</label>
          <textarea 
            id="description" 
            name="description" 
            [(ngModel)]="newItem.description" 
            required
            class="form-control">
          </textarea>
        </div>
        
        <button 
          type="submit" 
          [disabled]="!itemForm.form.valid"
          class="btn btn-primary">
          Add Item
        </button>
      </form>
      
      <div *ngIf="message" class="alert" [class.alert-success]="success" [class.alert-danger]="!success">
        {{ message }}
      </div>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
    }
    .form-group {
      margin-bottom: 15px;
    }
    label {
      display: block;
      margin-bottom: 5px;
      font-weight: bold;
    }
    .form-control {
      width: 100%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 4px;
      box-sizing: border-box;
    }
    .btn {
      padding: 10px 15px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    .btn-primary {
      background-color: #007bff;
      color: white;
    }
    .btn:disabled {
      background-color: #ccc;
      cursor: not-allowed;
    }
    .alert {
      margin-top: 15px;
      padding: 10px;
      border-radius: 4px;
    }
    .alert-success {
      background-color: #d4edda;
      color: #155724;
      border: 1px solid #c3e6cb;
    }
    .alert-danger {
      background-color: #f8d7da;
      color: #721c24;
      border: 1px solid #f5c6cb;
    }
  `]
})
export class AddItemComponent {
  newItem: DataItem = { id: 0, name: '', description: '' };
  message: string = '';
  success: boolean = false;

  constructor(private dataService: DataService) {}

  onSubmit(): void {
    // Generate a new ID (in a real app, this would come from the backend)
    this.newItem.id = Date.now();
    
    try {
      this.dataService.addItem(this.newItem);
      this.message = 'Item added successfully!';
      this.success = true;
      
      // Reset form
      this.newItem = { id: 0, name: '', description: '' };
      
      // Clear message after 3 seconds
      setTimeout(() => {
        this.message = '';
      }, 3000);
    } catch (error) {
      this.message = 'Error adding item: ' + (error as Error).message;
      this.success = false;
    }
  }
}

// Module
@NgModule({
  declarations: [
    DataListComponent,
    AddItemComponent
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  exports: [
    DataListComponent,
    AddItemComponent
  ]
})
export class MyModuleModule { }

// Example usage in a main app component
@Component({
  selector: 'app-root',
  template: `
    <div class="app-container">
      <header>
        <h1>Angular Module Example</h1>
      </header>
      
      <main>
        <section class="data-section">
          <app-data-list></app-data-list>
        </section>
        
        <section class="add-section">
          <app-add-item></app-add-item>
        </section>
      </main>
    </div>
  `,
  styles: [`
    .app-container {
      font-family: Arial, sans-serif;
      max-width: 1200px;
      margin: 0 auto;
      padding: 20px;
    }
    
    header {
      text-align: center;
      margin-bottom: 30px;
      padding-bottom: 15px;
      border-bottom: 2px solid #eee;
    }
    
    h1 {
      color: #333;
    }
    
    main {
      display: flex;
      flex-direction: column;
      gap: 30px;
    }
    
    @media (min-width: 768px) {
      main {
        flex-direction: row;
      }
      
      .data-section {
        flex: 2;
      }
      
      .add-section {
        flex: 1;
      }
    }
  `]
})
export class AppComponent {
  title = 'angular-module-app';
}