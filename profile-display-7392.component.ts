import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  username: string;
  phone: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img 
            *ngIf="user.avatar" 
            [src]="user.avatar" 
            alt="{{user.firstName}} {{user.lastName}}" 
            class="profile-avatar">
          <div class="default-avatar" *ngIf="!user.avatar">
            {{ user.firstName.charAt(0) }}{{ user.lastName.charAt(0) }}
          </div>
        </div>
        
        <div class="profile-body">
          <h2 class="profile-name">{{ user.firstName }} {{ user.lastName }}</h2>
          <p class="profile-username">@{{ user.username }}</p>
          <p class="profile-bio" *ngIf="user.bio">{{ user.bio }}</p>
          
          <div class="profile-info">
            <div class="info-row">
              <strong>Email:</strong>
              <span>{{ user.email }}</span>
            </div>
            
            <div class="info-row">
              <strong>Phone:</strong>
              <span>{{ user.phone }}</span>
            </div>
            
            <div class="info-row" *ngIf="user.location">
              <strong>Location:</strong>
              <span>{{ user.location }}</span>
            </div>
            
            <div class="info-row">
              <strong>Member Since:</strong>
              <span>{{ user.joinDate }}</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      max-width: 400px;
      width: 100%;
      border: 1px solid #e0e0e0;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      background: white;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      padding: 30px 20px 15px;
      text-align: center;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      border: 4px solid white;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      color: #2575fc;
      margin: 0 auto;
      border: 4px solid white;
    }
    
    .profile-body {
      padding: 20px;
    }
    
    .profile-name {
      margin: 0 0 5px 0;
      font-size: 24px;
      color: #333;
    }
    
    .profile-username {
      margin: 0 0 15px 0;
      color: #777;
      font-style: italic;
    }
    
    .profile-bio {
      margin: 0 0 20px 0;
      color: #555;
      line-height: 1.5;
    }
    
    .profile-info .info-row {
      display: flex;
      margin-bottom: 12px;
      padding-bottom: 8px;
      border-bottom: 1px dashed #eee;
    }
    
    .profile-info .info-row strong {
      width: 120px;
      color: #555;
    }
    
    .profile-info .info-row span {
      flex: 1;
      color: #666;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() user!: UserProfile;
}