# Troubleshooting Guide

## Backend Issues

### 1. Database Connection Issues

#### PostgreSQL Not Running
```
Error: could not connect to server: Connection refused
```
**Solutions:**
- **macOS**: `brew services start postgresql`
- **Linux**: `sudo systemctl start postgresql`
- **Windows**: Start PostgreSQL from Services or `pg_ctl -D "C:\Program Files\PostgreSQL\13\data" start`
- **Docker**: `docker run -d -e POSTGRES_PASSWORD=password -p 5432:5432 postgres`

#### Wrong Database Credentials
```
Error: FATAL: password authentication failed for user "postgres"
```
**Solutions:**
1. Check `.env` file has correct `DB_USER` and `DB_PASSWORD`
2. Verify PostgreSQL user exists: `psql -U postgres -l`
3. Reset password if needed: `ALTER USER postgres WITH PASSWORD 'newpassword';`

#### Database Doesn't Exist
```
Error: database "nammavasati" does not exist
```
**Solution:**
```bash
psql -U postgres
CREATE DATABASE nammavasati;
\q
```

---

### 2. Migration Issues

#### Conflicting Migrations
```
Error: Conflicting migrations detected
```
**Solution:**
```bash
# Merge migrations
python manage.py makemigrations --merge

# If still broken, reset database (development only!)
python manage.py migrate zero app_name
python manage.py migrate
```

#### Migration Not Applied
```
Error: No such table: app_table
```
**Solution:**
```bash
python manage.py showmigrations
python manage.py migrate
```

---

### 3. Virtual Environment Issues

#### Venv Not Activated
```
Error: No module named 'django'
```
**Solution:**
```bash
# Activate venv
source venv/bin/activate  # macOS/Linux
venv\Scripts\activate     # Windows

# Then install
pip install -r requirements.txt
```

#### Pip Not Upgrading
```
ERROR: Could not install packages due to EnvironmentError
```
**Solution:**
```bash
# Upgrade pip first
python -m pip install --upgrade pip

# Clear cache
pip cache purge

# Try again
pip install -r requirements.txt
```

---

### 4. Django Errors

#### Secret Key Not Set
```
ImproperlyConfigured: The SECRET_KEY setting must not be empty
```
**Solution:**
```bash
# Copy .env file
cp backend/.env.example backend/.env

# Generate secret key
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"

# Add to .env
SECRET_KEY=your-generated-key
```

#### Port Already in Use
```
Error: [Errno 48] Address already in use
```
**Solution:**
```bash
# Run on different port
python manage.py runserver 8001

# Or kill process on port 8000 (macOS/Linux)
lsof -ti:8000 | xargs kill -9
```

#### ALLOWED_HOSTS Error
```
DisallowedHost at /api/complaints/
```
**Solution:**
```env
# .env
ALLOWED_HOSTS=localhost,127.0.0.1,yourdomain.com
```

---

### 5. Celery / Redis Issues

#### Redis Connection Refused
```
Error: Connection refused
```
**Solution:**
- **macOS**: `brew services start redis`
- **Linux**: `sudo systemctl start redis-server`
- **Windows**: Download from https://github.com/microsoftarchive/redis/releases
- **Docker**: `docker run -d -p 6379:6379 redis:alpine`

#### Celery Tasks Not Running
```
Celery worker not processing tasks
```
**Solution:**
```bash
# Start Celery worker
celery -A config worker -l info

# In another terminal, start Celery beat (for auto-escalation)
celery -A config beat -l info
```

---

## Frontend Issues

### 1. NPM Installation Issues

#### node_modules Corrupted
```
Error: Cannot find module 'react'
```
**Solution:**
```bash
# Clean install
rm -rf node_modules package-lock.json
npm cache clean --force
npm install
```

#### npm Install Very Slow
**Solution:**
```bash
# Use npm ci instead of install
npm ci

# Or use yarn
npm install -g yarn
yarn install
```

---

### 2. Port Issues

#### Port 3000 Already in Use
```
Something is already listening on port 3000
```
**Solution:**
```bash
# Use different port
PORT=3001 npm start

# Or kill process (macOS/Linux)
lsof -ti:3000 | xargs kill -9
```

---

### 3. Build Issues

#### Build Fails with Memory Error
```
FATAL ERROR: CALL_AND_RETRY_LAST Allocation failed
```
**Solution:**
```bash
# Increase Node memory
NODE_OPTIONS=--max-old-space-size=2048 npm run build

# Or use custom build script
GENERATE_SOURCEMAP=false npm run build
```

#### CSS/SCSS Not Loading
```
Module not found: Can't resolve
```
**Solution:**
```bash
# Ensure Material-UI is installed
npm install @mui/material @emotion/react @emotion/styled

# Clear cache
npm cache clean --force
```

---

### 4. API Connection Issues

#### Cannot Connect to Backend
```
Failed to fetch from http://localhost:8000/api
```
**Solutions:**
1. Check backend is running: `curl http://localhost:8000/api/`
2. Check `.env.local` has correct `REACT_APP_API_URL`
3. Check CORS is enabled in Django settings
4. Check browser console for errors

#### CORS Error
```
Access to XMLHttpRequest blocked by CORS policy
```
**Solution:**
```python
# backend/config/settings.py
CORS_ALLOWED_ORIGINS = [
    "http://localhost:3000",
    "http://127.0.0.1:3000",
]
```

#### 401 Unauthorized
```
Error: Authentication credentials were not provided
```
**Solution:**
1. Check JWT token is sent in headers
2. Check token hasn't expired
3. Login again if token is invalid

---

### 5. React Specific

#### React Dev Tools Not Working
**Solution:**
1. Install React Developer Tools extension
2. Check "Allow in incognito" in Chrome extensions
3. Restart browser

#### Hot Reload Not Working
**Solution:**
```bash
# Kill npm process and restart
npm start

# Or clear cache
rm -rf .eslintcache
npm start
```

#### Component Not Rendering
```
Blank page or white screen
```
**Solutions:**
1. Check browser console for errors
2. Check component file syntax
3. Check import paths
4. Check props being passed

---

## Deployment Issues

### Docker Issues

#### Docker Build Fails
```
Error: command not found: docker
```
**Solution:**
- Install Docker from https://www.docker.com/

#### Container Won't Start
```
Error response from daemon
```
**Solution:**
```bash
# Check logs
docker logs <container-id>

# Remove old containers
docker system prune -a

# Rebuild
docker build -t nammavasati .
```

---

### AWS Deployment Issues

#### S3 Upload Fails
```
NoCredentialsError: Unable to locate credentials
```
**Solution:**
```env
AWS_ACCESS_KEY_ID=your-key
AWS_SECRET_ACCESS_KEY=your-secret
AWS_STORAGE_BUCKET_NAME=your-bucket
```

#### RDS Connection Fails
**Solution:**
1. Check security group allows PostgreSQL (5432)
2. Check RDS endpoint is correct
3. Check database name exists

---

## Performance Issues

### Backend Slow

#### Slow Database Queries
**Solution:**
```python
# Add database indexes
class Complaint(models.Model):
    status = models.CharField(db_index=True)
    created_at = models.DateTimeField(db_index=True)
```

#### Slow API Response
**Solution:**
1. Add caching:
   ```python
   from django.views.decorators.cache import cache_page
   
   @cache_page(60 * 5)  # 5 minutes
   def list_complaints(request):
       ...
   ```

2. Use select_related/prefetch_related:
   ```python
   Complaint.objects.select_related('student', 'assigned_to').all()
   ```

---

### Frontend Slow

#### Slow React Renders
**Solution:**
1. Use React.memo for expensive components
2. Use useCallback for event handlers
3. Use lazy loading for routes:
   ```javascript
   const AdminDashboard = lazy(() => import('./AdminDashboard'));
   ```

#### Large Bundle Size
**Solution:**
```bash
# Analyze bundle
npm run build -- --analyze

# Code split
const Component = lazy(() => import('./Component'));
```

---

## Testing Issues

### Backend Tests Fail

#### Fixture Not Found
```
Error: Fixture 'fixture_name' not found
```
**Solution:**
```bash
# Create fixtures first
python manage.py dumpdata app.model > app/fixtures/data.json
```

#### Test Database Not Created
```
Error: Database test_nammavasati does not exist
```
**Solution:**
```bash
python manage.py test --keepdb
```

---

### Frontend Tests Fail

#### Mock Not Working
```
TypeError: Cannot read property 'get' of undefined
```
**Solution:**
```javascript
// Ensure mock is set up before test
jest.mock('axios');
```

---

## Git/Version Control Issues

#### Cannot Commit (Pre-commit Hook)
```
Error: hook declined to update the ref
```
**Solution:**
```bash
# Skip hooks temporarily
git commit --no-verify

# Or fix the issue
black backend/
git add .
git commit -m "message"
```

#### Merge Conflicts
```
<<<<<<< HEAD
```
**Solution:**
1. Open file and resolve manually
2. Mark as resolved: `git add file.py`
3. Complete merge: `git commit`

---

## Getting More Help

### Debug Mode
```env
# .env
DEBUG=True
LOG_LEVEL=DEBUG
```

### Django Debug Toolbar
```bash
pip install django-debug-toolbar

# Add to settings.py
INSTALLED_APPS += ['debug_toolbar']
MIDDLEWARE += ['debug_toolbar.middleware.DebugToolbarMiddleware']
```

### Logging
```python
import logging
logger = logging.getLogger(__name__)
logger.debug("Debug message")
logger.error("Error message")
```

### Check System Info
```bash
# Python version
python --version

# Django version
python -c "import django; print(django.VERSION)"

# Node version
node --version
npm --version

# PostgreSQL version
psql --version
```

---

## Still Need Help?

1. **Search existing issues**: https://github.com/yourusername/nammavasati/issues
2. **Check error messages carefully**: Often contain the solution
3. **Google the error**: Usually found on Stack Overflow
4. **Ask in team chat**: With error message and steps to reproduce
5. **Create detailed issue**: Include error message, steps, environment info

**Remember**: Google the error + your tech stack. 99% of issues are already solved online!

---

**Last Updated**: January 2024
