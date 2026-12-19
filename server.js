require('dotenv').config();
const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD="Aq1442#56@t",
  database: process.env.DB_NAME || 'student_registration_db',
  port: Number(process.env.DB_PORT) || 3306,
  waitForConnections: true,
  connectionLimit: 10,
  allowPublicKeyRetrieval: true,
  ssl: false
});
// Get all students with their credit load
app.get('/api/students', async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT s.student_id, s.full_name, s.email, s.department, s.year_of_study, ' +
      'COALESCE(v.total_credits, 0) AS total_credits, ' +
      'COALESCE(v.total_courses, 0) AS total_courses ' +
      'FROM students s ' +
      'LEFT JOIN v_student_credit_load v ON s.student_id = v.student_id ' +
      'ORDER BY s.student_id'
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Add a new student
app.post('/api/students', async (req, res) => {
  const { student_id, full_name, email, department, year_of_study, password } = req.body;
  try {
    await pool.query(
      'INSERT INTO students (student_id, full_name, email, department, year_of_study, password_hash) ' +
      'VALUES (?, ?, ?, ?, ?, ?)',
      [student_id, full_name, email, department, Number(year_of_study), password || 'temp_hash']
    );
    res.status(201).json({ message: 'Student registered!' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// Get all courses
app.get('/api/courses', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM courses ORDER BY course_code');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Get enrollment report
app.get('/api/enrollments', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM v_enrollment_report');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Enroll a student
app.post('/api/enroll', async (req, res) => {
  const { student_id, course_code, academic_year } = req.body;
  try {
    await pool.query('CALL sp_enroll_student(?, ?, ?)', [
      student_id,
      course_code,
      academic_year || '2026/27'
    ]);
    res.status(201).json({ message: 'Enrolled successfully!' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// Drop a course
app.post('/api/drop', async (req, res) => {
  const { student_id, course_code, academic_year } = req.body;
  try {
    await pool.query('CALL sp_drop_course(?, ?, ?)', [
      student_id,
      course_code,
      academic_year || '2026/27'
    ]);
    res.json({ message: 'Course dropped!' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log('Server running at http://localhost:' + PORT);
});