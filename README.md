# 🌿 Student Mental Wellness & Support Tracking System
## Complete Setup Guide for Beginners

---

## STEP 1 — Open VS Code and Create Project Folder

1. Open **VS Code**
2. Press `Ctrl + Shift + `` ` (backtick) to open the Terminal
3. Type these commands one at a time, pressing Enter after each:

```
cd Desktop
mkdir wellness-app
cd wellness-app
code .
```

VS Code will reopen with your new folder. Now you'll see an empty project.

---

## STEP 2 — Copy All Project Files

Place ALL the files you downloaded into the `wellness-app` folder exactly as shown:

```
wellness-app/
│
├── server.js              ← Main server file
├── db.js                  ← MySQL connection
├── package.json           ← Project info
├── .env                   ← Your MySQL password (EDIT THIS!)
├── database.sql           ← Run this in MySQL Workbench
│
├── routes/
│   ├── auth.js            ← Login & signup
│   ├── students.js        ← Student features
│   ├── counselors.js      ← Counselor features
│   ├── admin.js           ← Admin panel
│   └── resources.js       ← Resources
│
└── public/
    ├── css/
    │   └── style.css      ← All styling
    └── pages/
        ├── login.html          ← Login & signup page
        ├── student-dashboard.html
        ├── counselor-dashboard.html
        ├── admin-dashboard.html
        ├── book-session.html
        ├── feedback.html
        └── resources.html
```

---

## STEP 3 — Set Up MySQL Database

1. Open **MySQL Workbench**
2. Click your connection (usually `Local instance MySQL`)
3. Click the **SQL editor** icon (looks like a document with a lightning bolt)
4. Click **File → Open SQL Script** and select `database.sql`
   OR copy-paste the contents of `database.sql` into the editor
5. Press `Ctrl + Shift + Enter` to run ALL the SQL
6. You should see green checkmarks — your database is ready!

---

## STEP 4 — Edit Your .env File (IMPORTANT!)

Open the `.env` file and change `your_mysql_password_here` to your actual MySQL password:

```
DB_PASSWORD=your_actual_mysql_password
```

If your MySQL has no password, leave it blank:
```
DB_PASSWORD=
```

---

## STEP 5 — Install Node.js Packages

In the VS Code Terminal (make sure you're in the wellness-app folder), run:

```
npm install
```

Wait for it to finish. You'll see a `node_modules` folder appear — that's normal!

---

## STEP 6 — Start the Server

In the terminal, type:

```
node server.js
```

You should see:
```
✅ MySQL connected successfully!
🌿 Student Mental Wellness App is running!
🌐 Open your browser and go to: http://localhost:3000
```

---

## STEP 7 — Open in Browser

Open **Google Chrome** or any browser and go to:

```
http://localhost:3000
```

Your app will load! 🎉

---

## TEST ACCOUNTS

After running database.sql, these accounts exist:
- **Admin:** admin@wellness.com / password
- **Counselor:** sarah@wellness.com / password  
- **Counselor:** michael@wellness.com / password

Sign up as a new Student using the Signup form.

---

## TESTING CHECKLIST

✅ Sign up as a new student
✅ Login as student → see student dashboard
✅ Book a session (select issue, counselor, date)
✅ Login as counselor → see student's session
✅ Counselor updates session status to "completed"
✅ Login as student → give feedback for completed session
✅ Login as admin → see all users, sessions, feedback stats
✅ Visit Resources page → see articles and videos
✅ Admin can add new resources

---

## COMMON ERRORS & FIXES

**Error: "MySQL connection failed"**
→ Check your .env file password
→ Make sure MySQL Workbench is running
→ Make sure you ran database.sql

**Error: "Cannot find module 'express'"**
→ Run `npm install` again in the terminal

**Error: "Port 3000 already in use"**
→ Change PORT=3001 in .env file
→ Or close any other running Node servers

**Page shows "Cannot GET /"**
→ Make sure server.js is running (`node server.js`)
→ Check that your public/pages/ folder has all HTML files

---

## LIVE RELOAD (optional but helpful)

Instead of restarting the server every time you edit a file, install nodemon:

```
npm install -g nodemon
nodemon server.js
```

Now the server restarts automatically when you save any file!

---

## PROJECT COMPLETE! 🎉

Your full-stack web application includes:
- ✅ MySQL database with 5 tables and foreign keys
- ✅ Node.js + Express backend with 5 route files
- ✅ Session-based authentication (login/logout)
- ✅ Password encryption with bcryptjs
- ✅ Student, Counselor, and Admin dashboards
- ✅ Session booking and management
- ✅ Star rating feedback system
- ✅ Resources section (articles, videos, exercises)
- ✅ Modern responsive UI with wellness theme
- ✅ Form validation and error handling
- ✅ Smooth animations and hover effects
