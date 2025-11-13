# MyEMS - Windows Setup Instructions

## 📋 What You Need to Install First

1. **MySQL** - https://dev.mysql.com/downloads/installer/
   - Default password: `!MyEMS1`
   
2. **Python 3.8+** - https://www.python.org/downloads/
   - ⚠️ **IMPORTANT**: Check "Add Python to PATH" during installation!
   
3. **Node.js 17+** - https://nodejs.org/
   - This automatically installs npm

---

## 🚀 Quick Start (3 Easy Steps)

### Step 1: Setup Databases
Double-click this file: **`setup-databases.bat`**

Or manually import all SQL files from `database\install\` folder using MySQL Workbench.

### Step 2: Install Dependencies
Double-click this file: **`install-python-dependencies.bat`**

Then open Command Prompt in `myems-web` folder:
```bash
cd myems-web
npm install --legacy-peer-deps
```

### Step 3: Start the Application

**Open 2 Command Prompt windows:**

**Window 1 - API Server:**
- Double-click: **`start-api.bat`**
- Or run: `cd myems-api` then `waitress-serve --listen=0.0.0.0:8000 app:api`

**Window 2 - Web Frontend:**
- Double-click: **`start-web.bat`**
- Or run: `cd myems-web` then `npm start`

---

## 🌐 Access Your Application

- **Web UI**: http://localhost:3000
  - Username: `administrator@myems.io`
  - Password: `!MyEMS1`

- **Admin UI** (Optional): http://localhost:8001
  - Double-click `start-admin.bat` to start
  - Username: `administrator`
  - Password: `!MyEMS1`

---

## ⚙️ Configuration

If your MySQL password is NOT `!MyEMS1`:

1. Open `myems-api\.env` file
2. Update all `MYEMS_*_DB_PASSWORD` values with your MySQL password

---

## 🔧 Troubleshooting

| Problem | Solution |
|---------|----------|
| "Python not found" | Reinstall Python and check "Add to PATH" |
| "Port 8000 already in use" | Close other apps using port 8000 |
| "Cannot connect to MySQL" | Check MySQL service is running, verify password in .env |
| "npm install fails" | Run: `npm cache clean --force` then try again |

---

## 📚 Documentation Files

- **`QUICK_START.md`** - Quick reference guide
- **`WINDOWS_SETUP_GUIDE.md`** - Detailed step-by-step instructions

---

## ⚠️ Important Notes

- Keep both command windows open while using MyEMS
- Default password is `!MyEMS1` - **change it in production!**
- This setup is for **development only**, not production use

---

## 📝 What Each Component Does

- **myems-api** - Backend API server (Python)
- **myems-web** - Main web interface (React)
- **myems-admin** - Admin configuration interface (HTML/JS)
- **database** - All MySQL database schemas

---

## 🆘 Need More Help?

- Check `WINDOWS_SETUP_GUIDE.md` for detailed instructions
- Official docs: https://myems.io
- API docs: https://myems.io/docs/api

