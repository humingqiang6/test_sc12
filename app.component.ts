import { Component } from '@angular/core';
import { DateFormatPipe } from './date-format.pipe';

@Component({
  selector: 'app-root',
  template: `
    <h1>Date Format Pipe Example</h1>
    
    <p>Default format (yyyy-MM-dd): {{ currentDate | dateFormat }}</p>
    <p>DD/MM/YYYY format: {{ currentDate | dateFormat:'dd/MM/yyyy' }}</p>
    <p>MM/DD/YYYY format: {{ currentDate | dateFormat:'MM/dd/yyyy' }}</p>
    <p>DD-MMM-YYYY format: {{ currentDate | dateFormat:'dd MMM yyyy' }}</p>
    <p>DD-MMMM-YYYY format: {{ currentDate | dateFormat:'dd MMMM yyyy' }}</p>
    <p>YYYY/MM/DD format: {{ currentDate | dateFormat:'yyyy/MM/dd' }}</p>
    <p>YYYY-MM-DD HH:mm:ss format: {{ currentDate | dateFormat:'yyyy-MM-dd HH:mm:ss' }}</p>
    <p>HH:mm:ss format: {{ currentDate | dateFormat:'HH:mm:ss' }}</p>
    <p>HH:mm format: {{ currentDate | dateFormat:'HH:mm' }}</p>
  `,
  standalone: true,
  imports: [DateFormatPipe]
})
export class AppComponent {
  currentDate: Date = new Date();
}