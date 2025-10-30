import { Component } from '@angular/core';
import { DataService, DataItem } from './data.service';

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