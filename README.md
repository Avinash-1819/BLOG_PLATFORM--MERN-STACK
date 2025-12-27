# Blog Platform - MERN Stack

A complete blog platform built with MongoDB, Express.js, React, and Node.js.

## Features

- User authentication with JWT
- Role-based access control (Admin, Author, Reader)
- Blog CRUD operations
- Comments and likes system
- Responsive design
- Admin and Author dashboards

## Project Structure

```
blog-platform/
├── frontend/          # React frontend
├── backend/           # Node.js + Express backend
├── README.md
└── .gitignore
```

## Setup Instructions

### Backend Setup

1. Navigate to backend folder:
   ```bash
   cd backend
   npm install
   ```

2. Start MongoDB service

3. Start the backend server:
   ```bash
   npm run dev
   ```

### Frontend Setup

1. Navigate to frontend folder:
   ```bash
   cd frontend
   npm install
   ```

2. Start the React development server:
   ```bash
   npm start
   ```

## Default Admin Credentials

- Email: admin@blog.com
- Password: admin123

## API Endpoints

- POST /api/auth/register - User registration
- POST /api/auth/login - User login
- GET /api/blogs - Get all blogs
- POST /api/blogs - Create blog (Author/Admin)
- PUT /api/blogs/:id - Update blog (Author/Admin)
- DELETE /api/blogs/:id - Delete blog (Author/Admin)
- POST /api/comments - Add comment
- GET /api/users - Get all users (Admin only)

## Technologies Used

- **Frontend**: React, React Router, Axios, CSS3
- **Backend**: Node.js, Express.js, MongoDB, Mongoose
- **Authentication**: JWT (JSON Web Tokens)
- **Database**: MongoDB