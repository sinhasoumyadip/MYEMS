# MyEMS Windows Setup Guide - Step by Step

This guide will help you set up and run MyEMS on your Windows laptop.

## Prerequisites

Before starting, you need to install the following software:

### 1. MySQL/MariaDB
- Download MySQL from: https://dev.mysql.com/downloads/installer/
- Or download MariaDB from: https://mariadb.org/download/
- Install it and remember the root password (default in MyEMS is: `!MyEMS1`)

### 2. Python
- Download Python 3.8 or later from: https://www.python.org/downloads/
- During installation, check "Add Python to PATH"
- Verify installation by opening Command Prompt and running:
  ```
  python --version
  ```

### 3. Node.js
- Download Node.js 17.0.0 or later from: https://nodejs.org/
- Install it (this will also install npm)
- Verify installation:
  ```
  node --version
  npm --version
  ```

---

## Step 1: Setup MySQL Databases

### 1.1 Start MySQL Service
- Open MySQL Command Line Client or MySQL Workbench
- Or use Command Prompt with MySQL in PATH

### 1.2 Create Databases
Open Command Prompt and navigate to your project directory, then run these commands:

```bash
cd database\install
```

Then execute each SQL file. You can use MySQL Command Line Client or MySQL Workbench:

**Option A: Using MySQL Command Line Client**
```bash
mysql -u root -p < myems_system_db.sql
mysql -u root -p < myems_user_db.sql
mysql -u root -p < myems_historical_db.sql
mysql -u root -p < myems_energy_db.sql
mysql -u root -p < myems_billing_db.sql
mysql -u root -p < myems_carbon_db.sql
mysql -u root -p < myems_energy_baseline_db.sql
mysql -u root -p < myems_energy_model_db.sql
mysql -u root -p < myems_energy_plan_db.sql
mysql -u root -p < myems_energy_prediction_db.sql
mysql -u root -p < myems_fdd_db.sql
mysql -u root -p < myems_reporting_db.sql
mysql -u root -p < myems_production_db.sql
```

**Option B: Using MySQL Workbench**
1. Open MySQL Workbench
2. Connect to your MySQL server
3. For each SQL file in `database\install\`:
   - File → Open SQL Script
   - Select the SQL file
   - Click the Execute button (⚡)

**Note:** If your MySQL root password is different from `!MyEMS1`, you'll need to update the `.env` file later.

---

## Step 2: Setup Python API Backend

### 2.1 Install Python Dependencies
Open Command Prompt and navigate to the API directory:

```bash
cd myems-api
pip install -r requirements.txt
```

### 2.2 Install Waitress (Windows Web Server)
```bash
pip install waitress
```

### 2.3 Copy Windows Compatibility Files
Find your Python installation path:
```bash
where python
```

Example output: `C:\Users\YourName\AppData\Local\Programs\Python\Python310\python.exe`

Copy the compatibility files to your Python Lib folder:
```bash
# Replace Python310 with your Python version
copy fcntl.py C:\Users\YourName\AppData\Local\Programs\Python\Python310\Lib\
copy pwd.py C:\Users\YourName\AppData\Local\Programs\Python\Python310\Lib\
```

### 2.4 Configure Environment
Create a `.env` file from the example:

```bash
copy example.env .env
```

Edit `.env` file with Notepad or any text editor:
- If your MySQL password is different, update all `MYEMS_*_DB_PASSWORD` values
- If MySQL is not on localhost, update the `MYEMS_*_DB_HOST` values
- Update `UPLOAD_PATH` to a Windows path, for example: `D:\myems\myems-admin\upload\`

### 2.5 Run the API Server
In the `myems-api` directory, run:

```bash
waitress-serve --listen=0.0.0.0:8000 app:api
```

The API should now be running on http://localhost:8000

**Keep this window open!**

---

## Step 3: Setup Web Frontend (myems-web)

### 3.1 Install Node.js Dependencies
Open a **NEW** Command Prompt window and navigate to:

```bash
cd myems-web
npm install --legacy-peer-deps
```

This may take a few minutes.

### 3.2 Configure API Endpoint
Edit the config file:
- Open `myems-web\src\config.js` in a text editor
- Make sure the API URL points to: `http://localhost:8000`

### 3.3 Run the Development Server
```bash
npm start
```

The web UI should now be running on http://localhost:3000

**Keep this window open!**

---

## Step 4: Setup Admin UI (myems-admin) - Optional

The Admin UI is a static website. You can serve it using a simple web server.

### 4.1 Using Python HTTP Server (Simple Method)
Open a **NEW** Command Prompt window:

```bash
cd myems-admin
python -m http.server 8001
```

The Admin UI should now be accessible at http://localhost:8001

### 4.2 Configure Admin UI API Connection
Edit `myems-admin\app\api.js` to ensure it points to:
```
http://localhost:8000
```

---

## Step 5: Access the Application

### Web UI (Main Application)
- URL: http://localhost:3000
- Default Username: `administrator@myems.io`
- Default Password: `!MyEMS1`

### Admin UI (System Configuration)
- URL: http://localhost:8001
- Default Username: `administrator`
- Default Password: `!MyEMS1`

### API Endpoint
- URL: http://localhost:8000
- You can test it by visiting: http://localhost:8000/version

---

## Troubleshooting

### Issue: "Module not found" errors
**Solution:** Make sure you installed all Python dependencies:
```bash
cd myems-api
pip install -r requirements.txt
```

### Issue: "Cannot connect to MySQL"
**Solution:** 
1. Make sure MySQL service is running
2. Check your `.env` file has correct database credentials
3. Verify MySQL is listening on port 3306

### Issue: "Port already in use"
**Solution:** 
- Change the port in the command (e.g., `--listen=0.0.0.0:8001` for API)
- Or stop the application using that port

### Issue: "npm install fails"
**Solution:** Try cleaning and reinstalling:
```bash
cd myems-web
rmdir /s /q node_modules
npm cache clean --force
npm install --legacy-peer-deps
```

### Issue: "Python not found"
**Solution:** 
- Reinstall Python and check "Add Python to PATH"
- Or use full path: `C:\Python310\python.exe` instead of `python`

---

## Running Everything Together

To run the complete system, you need **3 Command Prompt windows open**:

1. **Window 1 - API Server:**
   ```bash
   cd myems-api
   waitress-serve --listen=0.0.0.0:8000 app:api
   ```

2. **Window 2 - Web Frontend:**
   ```bash
   cd myems-web
   npm start
   ```

3. **Window 3 - Admin UI (Optional):**
   ```bash
   cd myems-admin
   python -m http.server 8001
   ```

---

## Quick Start Scripts

You can create batch files to start everything easily:

### start-api.bat
```batch
@echo off
cd myems-api
waitress-serve --listen=0.0.0.0:8000 app:api
pause
```

### start-web.bat
```batch
@echo off
cd myems-web
npm start
pause
```

### start-admin.bat
```batch
@echo off
cd myems-admin
python -m http.server 8001
pause
```

Save these as `.bat` files in the root directory and double-click to run.

---

## Next Steps

1. Access the Web UI at http://localhost:3000
2. Log in with default credentials
3. Configure your system through the Admin UI
4. Refer to the official documentation at https://myems.io for more details

---

## Important Notes

- The default password for all accounts is `!MyEMS1` - **change it in production!**
- This setup is for **development only**, not production use
- Make sure MySQL service is running before starting the API
- Keep all command windows open while using the system

---

## Need Help?

- Check the official documentation: https://myems.io
- Review component-specific README files in each directory
- Check the API documentation at: https://myems.io/docs/api

