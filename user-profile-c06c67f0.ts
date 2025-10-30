import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="'Avatar of ' + user.name"
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h2 class="user-name">{{ user.name }}</h2>
          <p class="user-email">{{ user.email }}</p>
          <p *ngIf="user.location" class="user-location">📍 {{ user.location }}</p>
        </div>
      </div>
      
      <div class="profile-details" *ngIf="user.bio || user.joinDate">
        <p *ngIf="user.bio" class="user-bio">{{ user.bio }}</p>
        <p *ngIf="user.joinDate" class="join-date">
          Member since: {{ user.joinDate | date:'longDate' }}
        </p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
    }
    
    .avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .user-info {
      flex: 1;
    }
    
    .user-name {
      margin: 0 0 5px 0;
      color: #333;
      font-size: 1.5em;
    }
    
    .user-email {
      margin: 0 0 5px 0;
      color: #666;
    }
    
    .user-location {
      margin: 0;
      color: #888;
      font-size: 0.9em;
    }
    
    .profile-details {
      border-top: 1px solid #eee;
      padding-top: 15px;
    }
    
    .user-bio {
      margin: 0 0 10px 0;
      color: #555;
      line-height: 1.5;
    }
    
    .join-date {
      margin: 0;
      color: #888;
      font-size: 0.9em;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}