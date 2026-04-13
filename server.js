// server.js — Main Server File
// This is the heart of your app. Run this with: node server.js

const express = require('express');
const session = require('express-session');
const path = require('path');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// ============================================
// MIDDLEWARE — code that runs on every request
// ============================================

// Parse JSON data from forms/API calls
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Serve static files (HTML, CSS, JS, images) from 'public' folder
app.use(express.static(path.join(__dirname, 'public')));

// Session management — keeps users logged in
app.use(session({
    secret: process.env.SESSION_SECRET || 'wellness_secret',
    resave: false,
    saveUninitialized: false,
    cookie: {
        secure: false,       // set to true if using HTTPS
        maxAge: 24 * 60 * 60 * 1000  // session lasts 24 hours
    }
}));

// ============================================
// ROUTES — connect URL paths to route files
// ============================================

const authRoutes = require('./routes/auth');
const studentRoutes = require('./routes/students');
const counselorRoutes = require('./routes/counselors');
const adminRoutes = require('./routes/admin');
const resourceRoutes = require('./routes/resources');

app.use('/api/auth', authRoutes);          // login, signup, logout
app.use('/api/students', studentRoutes);   // student-specific actions
app.use('/api/counselors', counselorRoutes); // counselor actions
app.use('/api/admin', adminRoutes);        // admin panel actions
app.use('/api/resources', resourceRoutes); // resources (articles/videos)

// ============================================
// PAGE ROUTES — serve HTML pages
// ============================================

// Home page redirects to login
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'login.html'));
});

// Protect dashboard pages — redirect to login if not logged in
app.get('/student-dashboard', requireAuth('student'), (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'student-dashboard.html'));
});
app.get('/counselor-dashboard', requireAuth('counselor'), (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'counselor-dashboard.html'));
});
app.get('/admin-dashboard', requireAuth('admin'), (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'admin-dashboard.html'));
});
app.get('/book-session', requireAuth('student'), (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'book-session.html'));
});
app.get('/feedback', requireAuth('student'), (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'feedback.html'));
});
app.get('/resources', (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'pages', 'resources.html'));
});

// API route to get current logged-in user info
app.get('/api/me', (req, res) => {
    if (req.session.user) {
        res.json({ success: true, user: req.session.user });
    } else {
        res.json({ success: false });
    }
});

// ============================================
// MIDDLEWARE FUNCTION — check if user is logged in
// ============================================
function requireAuth(role) {
    return (req, res, next) => {
        if (!req.session.user) {
            // Not logged in — redirect to login page
            return res.redirect('/');
        }
        if (role && req.session.user.role !== role && req.session.user.role !== 'admin') {
            // Wrong role — redirect to their correct dashboard
            return res.redirect('/');
        }
        next(); // All good — continue to the page
    };
}

// ============================================
// START THE SERVER
// ============================================
app.listen(PORT, () => {
    console.log('');
    console.log('🌿 Student Mental Wellness App is running!');
    console.log(`🌐 Open your browser and go to: http://localhost:${PORT}`);
    console.log('');
    console.log('📋 Test accounts (after running database.sql):');
    console.log('   Admin:     admin@wellness.com / password');
    console.log('   Counselor: sarah@wellness.com / password');
    console.log('   (Or sign up as a new student!)');
    console.log('');
});
