# MyEMS Quick Start Guide for Windows

## 🚀 Quick Setup (5 Steps)

### Step 1: Install Prerequisites
1. **MySQL/MariaDB** - https://dev.mysql.com/downloads/installer/
   - Default password: `!MyEMS1` (or remember your password)
2. **Python 3.8+** - https://www.python.org/downloads/
   - ⚠️ Check "Add Python to PATH" during installation
3. **Node.js 17+** - https://nodejs.org/
   - This installs npm automatically

### Step 2: Setup Databases
Run this batch file (double-click it):
```
setup-databases.bat
```
Or manually import all SQL files from `database\install\` folder in MySQL Workbench.

### Step 3: Install Python Dependencies
Run this batch file:
```
install-python-dependencies.bat
```

### Step 4: Install Node.js Dependencies
Open Command Prompt in `myems-web` folder and run:
```bash
cd myems-web
npm install --legacy-peer-deps
```

### Step 5: Start the Services
You need **2 windows open**:

**Window 1 - API Server:**
- Double-click: `start-api.bat`
- Or run: `cd myems-api` then `waitress-serve --listen=0.0.0.0:8000 app:api`

**Window 2 - Web Frontend:**
- Double-click: `start-web.bat`
- Or run: `cd myems-web` then `npm start`

## 🌐 Access the Application

- **Web UI**: http://localhost:3000
  - Username: `administrator@myems.io`
  - Password: `!MyEMS1`

- **Admin UI** (Optional): http://localhost:8001
  - Double-click `start-admin.bat` to start
  - Username: `administrator`
  - Password: `!MyEMS1`

- **API**: http://localhost:8000

## ⚙️ Configuration

### If MySQL password is different:
1. Edit `myems-api\.env` file
2. Update all `MYEMS_*_DB_PASSWORD` values with your MySQL password

### If MySQL is on different host:
1. Edit `myems-api\.env` file
2. Update all `MYEMS_*_DB_HOST` values

## 🔧 Troubleshooting

**"Python not found"**
- Reinstall Python with "Add to PATH" checked
- Or use full path to python.exe

**"Port 8000 already in use"**
- Close other applications using port 8000
- Or change port in start-api.bat

**"Cannot connect to MySQL"**
- Make sure MySQL service is running (Services → MySQL)
- Check .env file has correct password
- Verify MySQL is on port 3306

**"npm install fails"**
- Try: `npm cache clean --force`
- Then: `npm install --legacy-peer-deps`

## 📝 Important Notes

- Keep both command windows open while using MyEMS
- Default password is `!MyEMS1` - change it in production!
- This setup is for **development only**

## 📚 Full Documentation

See `WINDOWS_SETUP_GUIDE.md` for detailed instructions.

