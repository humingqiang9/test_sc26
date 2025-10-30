import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  company: {
    name: string;
  };
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-container">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
        </div>
        <div class="profile-details">
          <p><strong>ID:</strong> {{ user.id }}</p>
          <p><strong>Email:</strong> {{ user.email }}</p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Website:</strong> {{ user.website }}</p>
          <p><strong>Company:</strong> {{ user.company.name }}</p>
          <div class="address-section">
            <h4>Address:</h4>
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available.</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-container {
      background-color: #f9f9f9;
      padding: 15px;
      border-radius: 5px;
    }
    
    .profile-header h3 {
      margin: 0 0 15px 0;
      color: #333;
    }
    
    .profile-details p {
      margin: 8px 0;
      line-height: 1.5;
    }
    
    .address-section {
      margin-top: 15px;
      padding-top: 10px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4 {
      margin: 0 0 8px 0;
      color: #555;
    }
    
    .no-user {
      text-align: center;
      color: #666;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}