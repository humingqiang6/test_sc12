import { Component } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-root',
  template: `
    <div class="app-container">
      <h1>User Profile Example</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
    </div>
  `,
  styles: [`
    .app-container {
      padding: 20px;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
  `]
})
export class AppComponent {
  sampleUser: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    username: 'johndoe',
    bio: 'Software developer passionate about web technologies and user experience.',
    avatar: 'https://via.placeholder.com/80',
    joinDate: '2022-01-15',
    location: 'San Francisco, CA'
  };
}