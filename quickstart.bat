@echo off
REM Quick Start Script for Nammavasati (Windows)
REM Run this from the project root directory

echo.
echo 🚀 Nammavasati - Quick Start Setup (Windows)
echo =============================================
echo.

REM Check prerequisites
echo 📋 Checking prerequisites...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python not found. Please install Python 3.9+
    pause
    exit /b 1
)
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found. Please install Node 16+
    pause
    exit /b 1
)
echo ✅ Prerequisites check complete
echo.

REM Setup Backend
echo 📦 Setting up Backend...
cd backend

REM Create virtual environment
echo Creating virtual environment...
python -m venv venv
call venv\Scripts\activate.bat

REM Install dependencies
echo Installing Python dependencies...
python -m pip install --upgrade pip
pip install -r requirements.txt

REM Copy .env file
if not exist .env (
    echo Creating .env file...
    copy .env.example .env
    echo ⚠️  Please update .env with your database credentials
)

echo ✅ Backend setup complete
echo.

REM Setup Frontend
echo 📦 Setting up Frontend...
cd ..\frontend

REM Install dependencies
echo Installing Node dependencies...
call npm install

REM Copy .env file
if not exist .env.local (
    echo Creating .env.local file...
    copy .env.example .env.local
)

echo ✅ Frontend setup complete
echo.

REM Return to root
cd ..

echo 🎉 Setup complete!
echo.
echo 📝 Next steps:
echo 1. Update backend\.env with your PostgreSQL credentials
echo 2. Create PostgreSQL database: createdb nammavasati
echo 3. Run migrations: cd backend ^&^& python manage.py migrate
echo 4. Create superuser: python manage.py createsuperuser
echo 5. Start backend: python manage.py runserver
echo 6. In another terminal, start frontend: cd frontend ^&^& npm start
echo.
echo 📖 For detailed setup, see docs/SETUP.md
echo 🔗 Frontend: http://localhost:3000
echo 🔗 Backend API: http://localhost:8000/api
echo 🔗 Admin Panel: http://localhost:8000/admin
echo.
pause
