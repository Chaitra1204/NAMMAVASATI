# Installation & Setup Guide

## Prerequisites

Ensure you have installed:
- **Python 3.9+** ([Download](https://www.python.org/downloads/))
- **Node.js 16+** ([Download](https://nodejs.org/))
- **PostgreSQL 12+** ([Download](https://www.postgresql.org/download/))
- **Git** ([Download](https://git-scm.com/))

---

## Backend Setup (Django)

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/nammavasati.git
cd nammavasati/backend
```

### 2. Create Virtual Environment
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# macOS / Linux
python3 -m venv venv
source venv/bin/activate
```

### 3. Install Dependencies
```bash
pip install -r requirements.txt
```

### 4. Configure Environment Variables
Create a `.env` file in the `backend/` directory:

```env
# Django Settings
DEBUG=True
SECRET_KEY=your-secret-key-here-change-in-production
ALLOWED_HOSTS=localhost,127.0.0.1

# Database
DB_ENGINE=django.db.backends.postgresql
DB_NAME=nammavasati
DB_USER=postgres
DB_PASSWORD=your-password
DB_HOST=localhost
DB_PORT=5432

# Email (Optional)
EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_HOST_USER=your-email@gmail.com
EMAIL_HOST_PASSWORD=your-password

# AWS S3 (Optional)
USE_S3=False
AWS_ACCESS_KEY_ID=your-key
AWS_SECRET_ACCESS_KEY=your-secret
AWS_STORAGE_BUCKET_NAME=nammavasati

# Celery / Redis (Optional)
CELERY_BROKER_URL=redis://localhost:6379/0
```

### 5. Create PostgreSQL Database
```bash
# Login to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE nammavasati;
CREATE USER nammavasati_user WITH PASSWORD 'your-password';
ALTER ROLE nammavasati_user SET client_encoding TO 'utf8';
ALTER ROLE nammavasati_user SET default_transaction_isolation TO 'read committed';
ALTER ROLE nammavasati_user SET default_transaction_deferrable TO on;
ALTER ROLE nammavasati_user SET timezone TO 'UTC';
GRANT ALL PRIVILEGES ON DATABASE nammavasati TO nammavasati_user;

# Exit PostgreSQL
\q
```

Update `.env` with your database credentials.

### 6. Run Migrations
```bash
python manage.py makemigrations
python manage.py migrate
```

### 7. Create Superuser
```bash
python manage.py createsuperuser
# Enter email, password, etc.
```

### 8. Run Development Server
```bash
python manage.py runserver
```

**Backend available at**: `http://localhost:8000`  
**Admin panel**: `http://localhost:8000/admin/`

---

## Frontend Setup (React)

### 1. Navigate to Frontend Directory
```bash
cd ../frontend
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Configure Environment Variables
Create a `.env` file in the `frontend/` directory:

```env
REACT_APP_API_URL=http://localhost:8000/api
REACT_APP_DEBUG=true
```

### 4. Run Development Server
```bash
npm start
```

**Frontend available at**: `http://localhost:3000`

---

## Running Both Servers Simultaneously

### Option 1: Two Terminal Tabs
```bash
# Terminal 1: Backend
cd backend
source venv/bin/activate  # or venv\Scripts\activate on Windows
python manage.py runserver

# Terminal 2: Frontend
cd frontend
npm start
```

### Option 2: Use Concurrently (macOS/Linux)
In the root directory:
```bash
# Install concurrently
npm install -g concurrently

# Create a root package.json with scripts
concurrently "cd backend && python manage.py runserver" "cd frontend && npm start"
```

---

## Testing

### Backend Tests
```bash
cd backend
pytest
```

### Frontend Tests
```bash
cd frontend
npm test
```

---

## Database Reset (Development Only)
```bash
cd backend

# Remove all migrations except __init__.py
find . -path "*/migrations/*.py" -not -name "__init__.py" -delete

# Delete PostgreSQL database and recreate
dropdb nammavasati
createdb nammavasati

# Recreate migrations and migrate
python manage.py makemigrations
python manage.py migrate
python manage.py createsuperuser
```

---

## Troubleshooting

### PostgreSQL Connection Error
- Ensure PostgreSQL is running
- Check `.env` database credentials
- Verify database exists: `\l` in psql

### Port Already in Use (8000 or 3000)
```bash
# Change Django port
python manage.py runserver 8001

# Change React port (in .env or terminal)
PORT=3001 npm start
```

### Module Not Found Errors
```bash
# Backend
pip install --upgrade pip
pip install -r requirements.txt

# Frontend
rm -rf node_modules package-lock.json
npm install
```

### CORS Errors
Ensure `ALLOWED_HOSTS` and CORS settings in Django settings are correct.

---

## Next Steps

1. Read [ARCHITECTURE.md](ARCHITECTURE.md) for system design
2. Check [API.md](API.md) for endpoint documentation
3. Review [FEATURES.md](FEATURES.md) for feature specifications
4. Start with the feature roadmap in the main README

---

## Need Help?

- Create an issue on GitHub
- Check existing documentation in `/docs`
- Review [FAQ.md](FAQ.md)
