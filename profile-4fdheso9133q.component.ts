import { Component, Input } from '@angular/core';

export interface UserProfile {
  id?: number;
  name?: string;
  email?: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinDate?: Date;
  isOnline?: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'https://via.placeholder.com/150'" 
          [alt]="user.name || 'User Avatar'" 
          class="avatar"
        >
        <div class="user-info">
          <h2>{{ user.name || 'Anonymous User' }}</h2>
          <p class="email">{{ user.email }}</p>
          <div class="status" [class.online]="user.isOnline" [class.offline]="!user.isOnline">
            <span class="status-dot"></span>
            <span class="status-text">{{ user.isOnline ? 'Online' : 'Offline' }}</span>
          </div>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="detail-item" *ngIf="user.location">
          <label>Location:</label>
          <p>{{ user.location }}</p>
        </div>
        
        <div class="detail-item" *ngIf="user.joinDate">
          <label>Member since:</label>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      overflow: hidden;
      background: white;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      padding: 20px;
      background-color: #f9f9f9;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 10px 0;
    }
    
    .status {
      display: flex;
      align-items: center;
    }
    
    .status-dot {
      width: 10px;
      height: 10px;
      border-radius: 50%;
      margin-right: 5px;
    }
    
    .online .status-dot {
      background-color: #4caf50;
    }
    
    .offline .status-dot {
      background-color: #f44336;
    }
    
    .profile-details {
      padding: 20px;
    }
    
    .detail-item {
      margin-bottom: 15px;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      display: block;
      margin-bottom: 5px;
    }
    
    .detail-item p {
      margin: 0;
      color: #666;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {};
}