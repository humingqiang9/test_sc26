import { Component } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address: string;
  avatar?: string;
  bio?: string;
}

@Component({
  selector: 'app-root',
  template: `
    <div class="app-container">
      <h1>User Profile Demo</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
    </div>
  `,
  styles: [`
    .app-container {
      padding: 20px;
      font-family: Arial, sans-serif;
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
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer with 5 years of experience specializing in Angular and TypeScript.'
  };
}