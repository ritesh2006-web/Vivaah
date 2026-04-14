# DBMS Lab Project - Wedding Management System

## Overview
Full-stack web application for managing events, bookings, guests, vendors, venues, tasks, payments, and reports. Built as part of DBMS Lab project.

## Tech Stack
- **Frontend**: React 19 + Vite + Tailwind CSS + Axios
- **Backend**: Node.js + Express.js
- **Database**: MySQL (queries in `DB_SQL_QUERY.sql`, sample data in `Sample Data.sql`)
- **Other**: ESLint, PostCSS

## Project Structure
```
.
├── client-final/client/     # React frontend
├── server/                 # Node.js/Express backend
├── DB_SQL_QUERY.sql        # Database schema
├── Sample Data.sql         # Sample data insert queries
└── README.md
```

## Prerequisites
- Node.js (v18+)
- npm or yarn
- MySQL server
- Git

## Setup Instructions

### 1. Database Setup
1. Start MySQL server.
2. Create database: `CREATE DATABASE event_management;`
3. Run `DB_SQL_QUERY.sql` to create tables.
4. Run `Sample Data.sql` to insert sample data.

Update `server/.env` with DB credentials:
```
DB_HOST=localhost
DB_USER=root
DB_PASS=yourpassword
DB_NAME=event_management
PORT=5000
JWT_SECRET=your_jwt_secret
```

### 2. Backend Setup
```bash
cd server
npm install
npm start
```
Server runs on `http://localhost:5000`

### 3. Frontend Setup
```bash
cd client-final/client
npm install
npm run dev
```
App runs on `http://localhost:5173` (Vite default)

## API Endpoints
| Method | Endpoint              | Description          |
|--------|-----------------------|----------------------|
| POST   | `/api/auth/register`  | User registration   |
| POST   | `/api/auth/login`     | User login          |
| GET/POST | `/api/bookings`     | Manage bookings     |
| GET/POST | `/api/events`       | Manage events       |
| GET/POST | `/api/guests`       | Manage guests       |
| GET/POST | `/api/payments`     | Payment processing  |
| GET    | `/api/reports`       | Generate reports    |
| GET/POST | `/api/tasks`        | Task management     |
| GET/POST | `/api/vendors`      | Vendor management   |
| GET/POST | `/api/venues`       | Venue management    |

## Features
- User authentication (login/register)
- Dashboard with reports
- CRUD for events, bookings, guests, tasks, vendors, venues
- Payment tracking
- Responsive UI with Tailwind CSS

## Database Design
- Designed using ER modeling principles
- Normalized up to 3NF to eliminate redundancy
- Enforced referential integrity using foreign keys

<img width="1106" height="603" alt="image" src="https://github.com/user-attachments/assets/065f6cb5-dbee-45bb-a0f2-e47b330a0117" />

## Usage
1. Start MySQL and run SQL files.
2. Set up `.env` in server/.
3. Run backend: `cd server && npm start`
4. Run frontend: `cd client-final/client && npm run dev`
5. Access app at `http://localhost:5173`
6. Login with sample credentials or register new user.

## Scripts
**Server:**
- `npm start` - Start server
- `npm run dev` - Dev mode with nodemon (if configured)

**Client:**
- `npm run dev` - Start dev server
- `npm run build` - Build for production
- `npm run lint` - Lint code

## Database
- Tables for users, events, bookings, guests, payments, vendors, venues, tasks
- Relationships via foreign keys
- Sample data provided

## Screenshots
- Home Page
<img width="1880" height="929" alt="Screenshot 2026-04-14 011501" src="https://github.com/user-attachments/assets/81123afe-4fb8-4d53-8099-b31a8ffef442" />

- Dashboard
<img width="2236" height="1202" alt="image" src="https://github.com/user-attachments/assets/23864690-5fc5-46a5-91d6-f42295aec4b9" />

## Notes
- `.env` files ignored in `.gitignore`
- Update JWT_SECRET and DB credentials
- For production: Use PM2 for server, Nginx/Vercel for frontend

## Contributors
- Ritesh Puri (B124099)
- Tirtha Desai (B124147)
- Trisakha Sahoo (B124148)
- Viraj Shukla (B124154)

## License
MIT
