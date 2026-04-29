# Nammavasati - Implementation Roadmap

## Phase 1: MVP (Week 1)

### Backend
- [ ] Django project setup with DRF
- [ ] User authentication (JWT)
  - [ ] Student registration/login
  - [ ] Staff/Admin login
  - [ ] Role-based permissions
- [ ] Room management
  - [ ] Room CRUD
  - [ ] Room listing with filters
  - [ ] Occupancy tracking
- [ ] Booking system
  - [ ] Create booking
  - [ ] Cancel booking
  - [ ] My bookings list
- [ ] Complaint system
  - [ ] File complaint (with photo)
  - [ ] List complaints
  - [ ] Get complaint details
  - [ ] Basic categorization (keyword-based)
  - [ ] Priority assignment
- [ ] Payment tracking
  - [ ] Create payment entry
  - [ ] Mark as paid
  - [ ] List payments
- [ ] Admin dashboard (basic)
  - [ ] Occupancy stats
  - [ ] Complaint queue
  - [ ] Payment overview

### Frontend
- [ ] React setup + routing
- [ ] Authentication pages
  - [ ] Login page
  - [ ] Register page
  - [ ] Role selection
- [ ] Student portal
  - [ ] Room browsing page
  - [ ] Room details
  - [ ] Booking form
  - [ ] My bookings
  - [ ] File complaint page
  - [ ] My complaints list
  - [ ] Complaint details
  - [ ] Payment list
- [ ] Admin dashboard (basic)
  - [ ] Occupancy overview
  - [ ] Complaint queue table
  - [ ] Payment tracking
- [ ] Navigation/Layout
  - [ ] Header with navigation
  - [ ] Sidebar (collapsible)
  - [ ] Role-based menu

---

## Phase 2: Novelty Features (Week 1.5)

### Backend
- [ ] Smart triage enhancement
  - [ ] Improved keyword detection
  - [ ] Confidence scoring
  - [ ] Duplicate detection algorithm
  - [ ] Duplicate endpoint
- [ ] SLA + Escalation
  - [ ] SLA timer calculation
  - [ ] Auto-escalation job (Celery)
  - [ ] Escalation tracking
  - [ ] SLA API endpoint
- [ ] Roommate matching
  - [ ] Matching algorithm
  - [ ] Preference storage
  - [ ] Match score calculation
  - [ ] Matching endpoint
- [ ] Analytics endpoints
  - [ ] Dashboard stats
  - [ ] Heatmap data
  - [ ] Top recurring issues

### Frontend
- [ ] Smart triage UI
  - [ ] Category suggestion + override
  - [ ] Priority indicator
  - [ ] Duplicate detection modal
- [ ] SLA + Proof workflow
  - [ ] SLA timer display
  - [ ] Before/after photo upload (staff view)
  - [ ] Confirmation/reopen (student view)
  - [ ] Timeline visualization
- [ ] Roommate preferences
  - [ ] Preference form
  - [ ] Matching results + score explanation
- [ ] Analytics dashboard
  - [ ] Heatmap visualization
  - [ ] Top issues report
  - [ ] Staff performance

---

## Phase 3: Polish & Staff App (Week 2)

### Backend
- [ ] Staff task assignment optimization
- [ ] Email notifications (Celery)
- [ ] Receipt generation (PDF)
- [ ] Improved filtering/searching
- [ ] API documentation (Swagger/OpenAPI)

### Frontend
- [ ] Staff app (mobile-optimized)
  - [ ] Task queue
  - [ ] Task details
  - [ ] Photo upload workflow
  - [ ] Status updates
- [ ] Notifications UI
  - [ ] Toast notifications
  - [ ] Email notification preview
  - [ ] Notification settings
- [ ] Responsiveness
  - [ ] Mobile optimization
  - [ ] Tablet optimization
- [ ] Error handling & validation
  - [ ] Form validation feedback
  - [ ] API error messages
  - [ ] Loading states
- [ ] Testing
  - [ ] Unit tests (key functions)
  - [ ] Integration tests (API flows)

---

## Phase 4: Stretch Goals (If Time)

### Payment Gateway
- [ ] Razorpay integration
- [ ] Online payment flow
- [ ] Payment confirmation webhook

### Enhanced Features
- [ ] Student ratings for staff
- [ ] Complaint feedback surveys
- [ ] SMS notifications (Twilio)
- [ ] Real-time updates (WebSockets)
- [ ] Advanced search

### Deployment
- [ ] Docker setup
- [ ] Cloud deployment (AWS/Azure/Heroku)
- [ ] CI/CD pipeline
- [ ] Monitoring & logging

---

## Key Implementation Notes

### Database Models Priority
1. User (with roles)
2. Room, Booking
3. Complaint, ComplaintUpdate
4. Payment
5. RoommatePreference
6. Escalation

### API Development Strategy
- Start with core endpoints (auth, rooms, bookings, complaints)
- Add smart triage logic incrementally
- Test with Postman/Insomnia as you go
- Document with Swagger

### Frontend Development Strategy
- Build components in isolation
- Use Redux for state management
- Create reusable UI components
- Test routing early

### Testing Strategy
- Manual testing with frontend for each feature
- Postman collection for API testing
- Test smart triage algorithm with sample data
- Load test dashboard with dummy data

---

## Tech Stack Finalized

### Backend
- **Django 4.2** + **DRF 3.14**
- **PostgreSQL 12+**
- **Celery + Redis** (async tasks)
- **JWT authentication** (simple-jwt)
- **Pillow** (image handling)
- **drf-spectacular** (API docs)

### Frontend
- **React 18** + **React Router 6**
- **Redux Toolkit** (state)
- **Material-UI** (components)
- **Axios** (HTTP)
- **Recharts** (charts)
- **React Hook Form** (forms)

---

## Team Recommendations

**For 4 people:**
- **Person 1 (Lead)**: Backend architecture, models, authentication
- **Person 2**: Backend APIs (rooms, bookings, complaints)
- **Person 3**: Frontend (student portal, complaint flow)
- **Person 4**: Frontend (admin dashboard, analytics)

**For 3 people:**
- **Person 1**: Backend (models + core APIs)
- **Person 2**: Frontend (student portal)
- **Person 3**: Frontend (dashboard + novelty features)

**For 2 people:**
- **Person 1**: Backend (focus on core + smart triage)
- **Person 2**: Frontend (both portal and dashboard, MVP only)

---

## Success Criteria

### MVP (Must Have)
✅ Students can book rooms and file complaints
✅ Admins see live occupancy + complaint queue
✅ Complaints auto-categorized by smart triage
✅ Auto-escalation at 48h
✅ Payment tracking works
✅ System is stable and responsive

### Novelty (Nice to Have)
✅ Duplicate detection prevents redundant complaints
✅ SLA timer + proof workflow builds trust
✅ Heatmap shows problem areas
✅ Roommate matching algorithm works

### Wow Factor
✅ Staff app closes the loop (staff can upload proof in real-time)
✅ Student sees before/after proof + timeline
✅ Admin sees trends + recurring issues
✅ System looks professional (good UI/UX)

---

## Pre-Hackathon Checklist

- [ ] All team members have Python 3.9+, Node 16+, PostgreSQL set up
- [ ] Everyone cloned the repo and set up venv
- [ ] Ran `pip install -r requirements.txt`
- [ ] Ran `npm install` in frontend
- [ ] Everyone understands the architecture (ARCHITECTURE.md)
- [ ] API contract agreed (API.md)
- [ ] UI mockups / wireframes done (optional but recommended)
- [ ] Git workflow decided (branching strategy)
- [ ] Communication channels set up (Slack, Discord, etc.)

---

For detailed setup, see [SETUP.md](SETUP.md).
For API details, see [API.md](API.md).
For feature specs, see [FEATURES.md](FEATURES.md).
