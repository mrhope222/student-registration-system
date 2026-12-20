# Student Registration System

A full-stack Student Registration System built with Node.js, Express, and MySQL for Jimma University Information Science.

## Features
- Register new students (POST /api/students)
- View students and total credit load (GET /api/students)
- View available courses (GET /api/courses)
- Enroll students in courses (POST /api/enroll)
- Drop enrolled courses (POST /api/drop)
- View active enrollments (GET /api/enrollments)

## Setup Instructions
1. Import the database:
   mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS student_registration_db;"
   mysql -u root -p student_registration_db < database.sql
2. Install dependencies:
   npm install
3. Create a .env file in the root folder:
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_password
   DB_NAME=student_registration_db
   PORT=3000
4. Start the server:
   node server.js
5. Open http://localhost:3000 in your browser.
