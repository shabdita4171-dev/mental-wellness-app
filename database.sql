-- ============================================
-- Student Mental Wellness & Support System
-- Run this entire file in MySQL Workbench
-- ============================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS wellness_db;
USE wellness_db;

-- Step 2: Users table (students, counselors, admins)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,           -- stored as encrypted hash
    role ENUM('student', 'counselor', 'admin') NOT NULL DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 3: Mental health issues table
CREATE TABLE IF NOT EXISTS issues (
    id INT AUTO_INCREMENT PRIMARY KEY,
    issue_name VARCHAR(100) NOT NULL
);

-- Step 4: Counseling sessions table
-- student_id, counselor_id, issue_id all reference the users/issues tables
CREATE TABLE IF NOT EXISTS sessions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    counselor_id INT NOT NULL,
    issue_id INT NOT NULL,
    session_date DATE NOT NULL,
    session_time VARCHAR(20),
    status ENUM('pending', 'confirmed', 'completed', 'cancelled') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (counselor_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (issue_id) REFERENCES issues(id) ON DELETE CASCADE
);

-- Step 5: Feedback table (students rate sessions after completion)
CREATE TABLE IF NOT EXISTS feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE CASCADE
);

-- Step 6: Resources table (articles, videos for mental wellness)
CREATE TABLE IF NOT EXISTS resources (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    type ENUM('article', 'video', 'exercise', 'guide') NOT NULL,
    link VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- Insert sample data so you can test the app
-- ============================================

-- Sample issues
INSERT INTO issues (issue_name) VALUES
('Stress Management'),
('Anxiety'),
('Depression'),
('Academic Pressure'),
('Sleep Problems'),
('Loneliness'),
('Relationship Issues'),
('Self-Esteem'),
('Anger Management'),
('Grief & Loss');

-- Sample admin user (password: admin123)
INSERT INTO users (name, email, password, role) VALUES
('Admin User', 'admin@wellness.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

-- Sample counselor (password: counselor123)
INSERT INTO users (name, email, password, role) VALUES
('Dr. Sarah Johnson', 'sarah@wellness.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'counselor'),
('Dr. Michael Chen', 'michael@wellness.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'counselor');

-- Sample resources
INSERT INTO resources (title, description, type, link) VALUES
('5 Ways to Manage Stress', 'Practical techniques for daily stress relief including breathing exercises and mindfulness.', 'article', 'https://www.helpguide.org/articles/stress/stress-management.htm'),
('Guided Meditation for Anxiety', 'A 10-minute guided meditation session to calm anxiety and center your thoughts.', 'video', 'https://www.youtube.com/watch?v=O-6f5wQXSu8'),
('Progressive Muscle Relaxation', 'Step-by-step muscle relaxation exercise to release physical tension from stress.', 'exercise', 'https://www.anxietycanada.com/articles/how-to-do-progressive-muscle-relaxation/'),
('Understanding Depression', 'A comprehensive guide to understanding depression symptoms and seeking help.', 'guide', 'https://www.nimh.nih.gov/health/topics/depression'),
('Sleep Hygiene Tips', 'Improve your sleep quality with these evidence-based tips for better rest.', 'article', 'https://www.sleepfoundation.org/sleep-hygiene'),
('Box Breathing Technique', 'Simple 4-4-4-4 breathing exercise for immediate stress and anxiety relief.', 'exercise', 'https://www.healthline.com/health/box-breathing');

-- NOTE: When users sign up through the app, their passwords will be properly hashed.
-- The sample passwords above are hashed versions of "password" for testing.
-- Use the signup page to create real accounts.
