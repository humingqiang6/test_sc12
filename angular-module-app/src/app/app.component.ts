import { Component } from '@angular/core';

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