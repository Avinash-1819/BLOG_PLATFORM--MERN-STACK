# Blog Platform Setup Guide

## Prerequisites

1. **Node.js** (v14 or higher)
2. **MongoDB** (v4.4 or higher)
3. **npm** or **yarn**

## Installation Steps

### 1. Clone/Download the Project

Ensure you have the complete project structure:
```
blog-platform/
├── frontend/
├── backend/
├── README.md
├── .gitignore
└── SETUP.md
```

### 2. Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start MongoDB service on your system

4. Create admin user (run this once):
   ```bash
   npm run setup
   ```

5. Start the backend server:
   ```bash
   npm run dev
   ```

   The backend will run on `http://localhost:5000`

### 3. Frontend Setup

1. Open a new terminal and navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the React development server:
   ```bash
   npm start
   ```

   The frontend will run on `http://localhost:3000`

## Default Credentials

After running the setup script, you can login with:

- **Admin Account:**
  - Email: `admin@blog.com`
  - Password: `admin123`

## Testing the Application

1. **Register a new user** as an Author or Reader
2. **Login with admin** to access admin dashboard
3. **Create blogs** as an Author
4. **Test all features** including comments and likes

## Project Structure

### Backend (`/backend`)
- `server.js` - Main server file
- `config/` - Database and environment configuration
- `models/` - MongoDB schemas (User, Blog, Comment)
- `controllers/` - Business logic
- `routes/` - API endpoints
- `middleware/` - Authentication and error handling
- `utils/` - Helper functions

### Frontend (`/frontend`)
- `src/App.jsx` - Main React component
- `src/pages/` - Page components
- `src/components/` - Reusable components
- `src/context/` - React context for state management
- `src/api/` - API configuration
- `src/styles/` - CSS files

## API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user

### Blogs
- `GET /api/blogs` - Get all blogs (with pagination)
- `GET /api/blogs/:slug` - Get single blog
- `POST /api/blogs` - Create blog (Author/Admin only)
- `PUT /api/blogs/:id` - Update blog (Author/Admin only)
- `DELETE /api/blogs/:id` - Delete blog (Author/Admin only)
- `POST /api/blogs/:id/like` - Like/unlike blog
- `GET /api/blogs/my-blogs` - Get user's blogs (Author/Admin only)

### Comments
- `GET /api/comments/blog/:blogId` - Get blog comments
- `POST /api/comments/blog/:blogId` - Add comment
- `DELETE /api/comments/:id` - Delete comment

### Users (Admin only)
- `GET /api/users` - Get all users
- `PUT /api/users/:id/role` - Update user role
- `DELETE /api/users/:id` - Delete user

## Features

### User Roles
- **Reader**: Can read blogs, like, and comment
- **Author**: Can create, edit, delete own blogs + Reader permissions
- **Admin**: Full access to all features + user management

### Blog Features
- Create, read, update, delete blogs
- Rich text content
- Tags system
- Like/unlike functionality
- Comments system
- Search functionality
- Pagination

### Dashboard Features
- **Author Dashboard**: Manage own blogs, view statistics
- **Admin Dashboard**: Manage all users and blogs, view system statistics

## Troubleshooting

### Common Issues

1. **MongoDB Connection Error**
   - Ensure MongoDB is running
   - Check connection string in `backend/config/db.js`

2. **Port Already in Use**
   - Backend: Change PORT in `backend/.env`
   - Frontend: React will prompt to use different port

3. **CORS Issues**
   - Ensure backend is running on port 5000
   - Check proxy setting in `frontend/package.json`

4. **Authentication Issues**
   - Clear localStorage in browser
   - Check JWT_SECRET in `backend/.env`

### Development Tips

1. **Hot Reload**: Both frontend and backend support hot reload
2. **Database Reset**: Drop the `blog_platform` database to start fresh
3. **Logs**: Check console for detailed error messages
4. **API Testing**: Use Postman or similar tools to test API endpoints

## Production Deployment

### Backend
1. Set environment variables:
   - `NODE_ENV=production`
   - `JWT_SECRET=your-secure-secret`
   - `MONGODB_URI=your-production-mongodb-uri`

2. Build and start:
   ```bash
   npm start
   ```

### Frontend
1. Build the React app:
   ```bash
   npm run build
   ```

2. Serve the build folder using a web server

## Support

For issues or questions:
1. Check the console for error messages
2. Verify all dependencies are installed
3. Ensure MongoDB is running
4. Check network connectivity between frontend and backend