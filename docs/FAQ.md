# Frequently Asked Questions (FAQ)

## General Questions

### What is Nammavasati?
Nammavasati is a hackathon project that digitizes hostel and PG room allocation and complaint management. It solves the problem of spreadsheets, WhatsApp groups, and lost complaints by providing an integrated platform for students, management, and maintenance staff.

### Who is this for?
- **Students**: Easy room booking, complaint filing, payment tracking
- **Management**: Real-time occupancy, complaint queue, payment tracking, analytics
- **Staff**: Task assignments, photo proofs, status updates

### Tech Stack
- **Backend**: Django 4.2 + PostgreSQL
- **Frontend**: React 18 + Material-UI
- **Task Queue**: Celery + Redis
- **Deployment**: Docker-ready (AWS/Azure/Heroku)

---

## Setup & Installation

### Q: I'm getting a `No module named 'django'` error
**A**: You need to activate the virtual environment and install dependencies:
```bash
cd backend
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### Q: PostgreSQL connection refused
**A**: Check:
1. PostgreSQL is running: `psql -U postgres`
2. Database exists: `CREATE DATABASE nammavasati;`
3. `.env` has correct credentials
4. Port is correct (default: 5432)

### Q: Port 3000/8000 already in use
**A**: Change port:
```bash
# Django on port 8001
python manage.py runserver 8001

# React on port 3001
PORT=3001 npm start
```

### Q: `npm install` is very slow
**A**: Use npm cache:
```bash
npm cache clean --force
npm install
```

---

## Development Questions

### Q: How do I run both backend and frontend?
**A**: In separate terminals:
```bash
# Terminal 1 - Backend
cd backend
source venv/bin/activate
python manage.py runserver

# Terminal 2 - Frontend
cd frontend
npm start
```

### Q: How do I create database migrations?
**A**: After modifying models:
```bash
cd backend
python manage.py makemigrations
python manage.py migrate
```

### Q: How do I add a new API endpoint?
**A**: Follow the pattern in `backend/app/views.py`:
1. Create a serializer in `serializers.py`
2. Create a viewset in `views.py`
3. Register in `urls.py`
4. Test with Postman/curl
5. Document in `docs/API.md`

### Q: How do I add a new page to the frontend?
**A**: 
1. Create component in `frontend/src/pages/NewPage.js`
2. Add route in `frontend/src/App.js`
3. Add navigation link in header
4. Style with Material-UI components

### Q: Can I use different UI library instead of Material-UI?
**A**: Yes, but make sure the team agrees. Material-UI is recommended for speed. If you switch, update `package.json` and notify the team.

---

## Features & Functionality

### Q: How does smart triage work?
**A**: When a complaint is filed:
1. System extracts keywords (tap, leak, light, etc.)
2. Matches to category (plumbing, electrical, etc.)
3. Assigns priority based on keywords + history
4. Detects duplicates by comparing title + category + location
5. If duplicate found, suggests merging to existing complaint

**Confidence**: Higher confidence = more certain categorization

### Q: What's the SLA timer?
**A**: Service Level Agreement - complaint should be resolved within 48 hours:
- **Green**: >24h remaining
- **Yellow**: 24h-1h remaining
- **Red**: <1h remaining
- **Auto-escalates**: If >48h, escalates to manager/director

### Q: How does roommate matching work?
**A**: Algorithm considers:
- Same major/course (30 points)
- Same year (30 points)
- Compatible sleep schedule (25 points)
- No dealbreaker violations (smoking, visitors, quiet hours) (15 points)
- **Total**: 0-100 scale

Example: "85% match because same year + night owl schedule"

### Q: Can students edit complaints after filing?
**A**: Not in MVP. They can file a new complaint or comment on existing. Edit feature can be added in Phase 2.

### Q: How are complaints escalated?
**A**: Automatically after 48 hours:
1. Cron job checks every hour
2. Finds open complaints created >48h ago
3. Escalates to manager, updates status
4. Sends email notification
5. Can be manually escalated by admin

---

## Payment Questions

### Q: How do I enable payment gateway?
**A**: In Phase 2, integrate Razorpay/Stripe:
```python
# backend/payments/views.py
from razorpay import Client
```
See `docs/FEATURES.md` for details.

### Q: Can students pay online in MVP?
**A**: Not in MVP. MVP supports "Mark as paid" manually. Payment gateway is optional.

### Q: What's the late fee calculation?
**A**: Default: ₹50/day after due date. Edit in `settings.py`:
```python
LATE_FEE_PER_DAY = 50
```

---

## Testing Questions

### Q: How do I write tests?
**A**:
```bash
# Backend (Python)
cd backend
pytest tests/test_complaints.py -v

# Frontend (JavaScript)
cd frontend
npm test -- src/components/ComplaintForm.test.js
```

### Q: What's the test coverage target?
**A**: 80% for critical features. Use:
```bash
pytest --cov=. backend/
```

### Q: How do I test API endpoints?
**A**: Use Postman/Insomnia:
1. Set base URL: `http://localhost:8000/api/`
2. Set Authorization header: `Bearer <token>`
3. Test endpoints from `docs/API.md`

---

## Deployment Questions

### Q: Can I deploy this to Heroku?
**A**: Yes! Add `Procfile`:
```
web: gunicorn config.wsgi --log-file -
release: python backend/manage.py migrate
```

### Q: How do I deploy to AWS?
**A**: Use AWS ECS + RDS:
1. Build Docker image
2. Push to ECR
3. Create ECS service
4. Use RDS for PostgreSQL
5. Use S3 for media files

### Q: Can I use Docker?
**A**: Yes, create `Dockerfile` and `docker-compose.yml` for local development.

---

## Common Errors

### Error: `CSRF token missing`
**Solution**: Ensure `django-cors-headers` is configured in settings.

### Error: `No such table`
**Solution**: Run migrations:
```bash
python manage.py migrate
```

### Error: `Module not found` (React)
**Solution**: Clear cache and reinstall:
```bash
rm -rf node_modules package-lock.json
npm install
```

### Error: `Connection refused` (PostgreSQL)
**Solution**: Ensure PostgreSQL service is running:
```bash
# macOS
brew services start postgresql

# Linux
sudo systemctl start postgresql

# Windows
# Start from Services or use pg_ctl
```

---

## Hackathon-Specific

### Q: How much time should I spend on each part?
**A**: 
- Setup & Architecture: 30 min
- Core Backend APIs: 5 hours
- Student Portal UI: 4 hours
- Admin Dashboard: 3 hours
- Smart Triage + Escalation: 2 hours
- Testing & Polish: 2 hours

### Q: What features should I skip for MVP?
**A**: For speed, skip in MVP:
- Payment gateway (use mock)
- Email notifications (log to console)
- Advanced matching algorithm (simple scoring)
- Staff mobile app (add web view only)

### Q: Should I use a template?
**A**: For React: Consider `create-react-app` or Vite for faster build.
For Django: Use Django project template, customize settings.

### Q: How do I demo this?
**A**: 
1. Create test accounts (student, admin, staff)
2. File a complaint with photo
3. Show auto-categorization
4. Assign to staff
5. Show dashboard with heatmap
6. Show escalation after 48h
7. Show proof workflow

---

## Credits & Support

### Team Resources
- **GitHub Docs**: https://docs.github.com
- **Django Docs**: https://docs.djangoproject.com
- **React Docs**: https://react.dev
- **Material-UI Docs**: https://mui.com

### Getting Help
1. Check this FAQ first
2. Search GitHub issues
3. Ask in team chat
4. Create a GitHub issue with details

---

**Last updated**: January 2024
**Version**: 1.0 (Hackathon MVP)

For more detailed information, see:
- [SETUP.md](SETUP.md) - Installation guide
- [ARCHITECTURE.md](ARCHITECTURE.md) - System design
- [API.md](API.md) - API documentation
- [FEATURES.md](FEATURES.md) - Feature specifications
