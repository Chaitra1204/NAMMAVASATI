# Nammavasati 🏠
## PG and Hostel Room Allocation & Complaint Management System

**A hackathon project to digitize hostel operations and empower students with transparency.**

![Tech Stack](https://img.shields.io/badge/Tech-React%20%7C%20Django%20%7C%20PostgreSQL-blue)
![Status](https://img.shields.io/badge/Status-Hackathon%202026-green)

---

## 🎯 The Problem

Hostels and PGs still rely on:
- **Spreadsheets & physical registers** for room allocation
- **WhatsApp groups** for complaint management (complaints get lost)
- **No tracking system** → same issues repeat
- **Student frustration** → feels unheard
- **Staff overwhelm** → no prioritization

---

## 💡 The Solution

### Core Features ✅
1. **Student Portal**
   - Browse & book available rooms
   - Set roommate preferences (course, year, sleep schedule, dealbreakers)
   - File complaints with photo evidence
   - Track complaint status in real-time

2. **Management Dashboard**
   - Real-time occupancy tracking & visualization
   - Complaint priority queue with auto-triage
   - Staff assignment & task management
   - Payment tracking & late fee management
   - Auto-escalation alerts (48h+ unresolved)

3. **Smart Roommate Matching**
   - Algorithm: course + year + sleep schedule compatibility
   - Match score explanation ("85% match because...")
   - Dealbreaker settings (smoking, visitors, study hours)

4. **Automated Escalation**
   - Complaints auto-escalate to senior staff after 48h
   - Escalation notifications
   - SLA timer visibility

### 🚀 Novelty Features (High-Value, Doable)

#### 1. **Smart Complaint Triage + Duplicate Detection**
- Auto-categorize complaints (plumbing, electrical, cleaning, security, other)
- AI-lite keyword-based priority ranking
- Duplicate detection: "This issue already exists in Room 203—join thread?"
- **Why it wins**: Shows intelligence + reduces management load

#### 2. **SLA + Transparency Layer**
- Each complaint displays: status → assigned staff → ETA → escalation level
- "Resolution proof" workflow: staff uploads before/after photos
- Student can confirm or request reopen if unsatisfied
- **Why it wins**: Solves "students feel unheard" with accountability

#### 3. **Analytics Heatmap Dashboard**
- Floor-wise occupancy visualization
- Complaint heatmap by type & location
- "Top recurring issues this month" + avg resolution time per staff
- Staff performance metrics
- **Why it wins**: Demonstrates system impact beyond CRUD

#### 4. **Role-Based Staff App** (Bonus)
- Dedicated mobile-friendly view for maintenance & admin staff
- Task list with priority & SLA timers
- Photo upload & status updates
- **Why it wins**: Closes the loop; reduces reliance on manual communication

---

## 📊 Architecture

```
nammavasati/
├── backend/                 # Django REST API
│   ├── accounts/           # User auth (student, staff, admin)
│   ├── rooms/              # Room management & booking
│   ├── complaints/         # Complaint tracking & triage
│   ├── staff/              # Task & staff management
│   ├── payments/           # Payment tracking & receipts
│   ├── analytics/          # Heatmaps & KPIs
│   ├── config/             # Settings & middleware
│   └── requirements.txt
│
├── frontend/               # React SPA
│   ├── src/
│   │   ├── pages/         # Student portal, admin dashboard, staff app
│   │   ├── components/    # Reusable UI components
│   │   ├── services/      # API client
│   │   ├── hooks/         # Custom React hooks
│   │   └── App.js
│   ├── public/
│   └── package.json
│
├── docs/                   # Documentation
│   ├── API.md             # API endpoints
│   ├── ARCHITECTURE.md    # System design & DB schema
│   ├── SETUP.md           # Installation & run instructions
│   └── FEATURES.md        # Feature specs
│
└── .github/workflows/      # CI/CD pipelines
```

---

## 🚀 Quick Start

### Prerequisites
- Python 3.9+ | Node.js 16+ | PostgreSQL 12+
- Git

### Backend Setup
```bash
cd backend
python -m venv venv
source venv/Scripts/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

### Frontend Setup
```bash
cd frontend
npm install
npm start
```

**Frontend**: http://localhost:3000  
**Backend API**: http://localhost:8000/api/

---

## 📋 Database Schema Overview

### Core Models
- **User** (Student, Staff, Admin)
- **Room** (capacity, floor, price, amenities)
- **Booking** (user → room, dates, status)
- **Roommate Preference** (course, year, sleep schedule, dealbreakers)
- **Complaint** (title, category, priority, status, assigned staff, photos)
- **Payment** (user, amount, due date, status, receipts)
- **Escalation** (complaint → timestamp, level, assigned staff)

---

## 🔄 API Endpoints (Summary)

| Feature | Endpoint | Method |
|---------|----------|--------|
| **Students** | | |
| Browse rooms | `GET /api/rooms/` | GET |
| Book room | `POST /api/bookings/` | POST |
| File complaint | `POST /api/complaints/` | POST |
| Track complaint | `GET /api/complaints/{id}/` | GET |
| **Management** | | |
| Dashboard stats | `GET /api/analytics/dashboard/` | GET |
| Complaint queue | `GET /api/complaints/?status=open` | GET |
| Assign staff | `POST /api/complaints/{id}/assign/` | POST |
| Update payment | `POST /api/payments/{id}/` | POST |
| **Analytics** | | |
| Heatmap data | `GET /api/analytics/heatmap/` | GET |
| Top issues | `GET /api/analytics/top-issues/` | GET |

---

## 🎬 Demo Scenarios

### Scenario 1: Student Files Complaint
1. Student uploads photo of broken tap
2. System auto-categorizes as "plumbing"
3. System sets priority based on keywords + history
4. Duplicate detection: "Similar issue in Room 203"
5. Complaint appears in management queue with SLA timer
6. After 24h, if unresolved → escalation alert to manager

### Scenario 2: Staff Resolves & Provides Proof
1. Staff assigned to complaint
2. Staff uploads before/after photos
3. Status auto-updates to "resolved"
4. Student gets notification
5. Student confirms or reopens
6. Analytics updated: resolution time, staff performance

### Scenario 3: Manager Analyzes Trends
1. Opens dashboard → heatmap shows complaint hotspots
2. Identifies "plumbing issues on 3rd floor"
3. Sees avg resolution time: 36h (below 48h SLA)
4. Downloads staff performance report for review

---

## 🎓 Tech Stack Details

### Backend
- **Framework**: Django 4.2+ with Django REST Framework
- **Database**: PostgreSQL
- **Authentication**: JWT (Simple JWT)
- **Image Storage**: AWS S3 or local media files
- **Task Queue**: Celery (for auto-escalation emails)
- **Email**: Django Mail

### Frontend
- **Framework**: React 18+
- **State Management**: Redux Toolkit or Context API
- **UI Library**: Material-UI or Tailwind CSS
- **Charts**: Chart.js / Recharts (for heatmaps)
- **Form Handling**: React Hook Form
- **API Client**: Axios

---

## 📝 Implementation Priority (Hackathon Scope)

### Phase 1: Must Ship ⭐⭐⭐
- [ ] User authentication (student, staff, admin roles)
- [ ] Room CRUD + booking system
- [ ] Basic complaint filing + photo upload
- [ ] Occupancy dashboard
- [ ] Staff assignment workflow
- [ ] Payment tracking (mark paid/unpaid)
- [ ] Auto-escalation after 48h

### Phase 2: Novelty Features ⭐⭐
- [ ] Smart complaint triage (auto-categorize)
- [ ] Duplicate detection algorithm
- [ ] SLA timer + proof workflow
- [ ] Analytics heatmap
- [ ] Top recurring issues report

### Phase 3: Polish & Extras ⭐
- [ ] Staff mobile app view
- [ ] Payment gateway integration (Razorpay/Stripe simulation)
- [ ] Email notifications
- [ ] Roommate matching algorithm refinement

---

## 🤝 Contributing

1. Fork the repo
2. Create a feature branch: `git checkout -b feature/smart-triage`
3. Commit changes: `git commit -m "Add smart complaint triage"`
4. Push: `git push origin feature/smart-triage`
5. Open a Pull Request

---

## 📄 License

MIT License - See LICENSE file

---

## 👥 Team

Built with ❤️ for the Hackathon 2026

---

## 📞 Support

For questions or issues:
- Create a GitHub Issue
- Check [docs/FAQ.md](docs/FAQ.md)

---

**Let's digitize hostels. Let's make students heard. Let's build Nammavasati.** 🚀
