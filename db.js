// db.js — MySQL Database Connection
// This file creates a pool of connections to MySQL
// A "pool" means Node.js keeps connections open for reuse (faster!)

const mysql = require('mysql2');
require('dotenv').config(); // Load values from .env file

// Create the connection pool
const pool = mysql.createPool({
    host: process.env.DB_HOST,         // usually 'localhost'
    user: process.env.DB_USER,         // usually 'root'
    password: process.env.DB_PASSWORD, // your MySQL password
    database: process.env.DB_NAME,     // wellness_db
    port: process.env.DB_PORT || 3306,
    waitForConnections: true,
    connectionLimit: 10,               // max 10 simultaneous connections
    queueLimit: 0
});

// Convert to promise-based so we can use async/await
const promisePool = pool.promise();

// Test the connection when the server starts
pool.getConnection((err, connection) => {
    if (err) {
        console.error('❌ MySQL connection failed:', err.message);
        console.error('👉 Check your .env file password and make sure MySQL is running!');
    } else {
        console.log('✅ MySQL connected successfully!');
        connection.release(); // Return connection to pool
    }
});

module.exports = promisePool;
