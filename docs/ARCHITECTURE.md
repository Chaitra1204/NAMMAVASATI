# System Architecture & Database Schema

## System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                         Client Layer                             │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │         React SPA (http://localhost:3000)                │   │
│  │  ┌─────────┐  ┌──────────┐  ┌────────┐  ┌─────────────┐ │   │
│  │  │ Student │  │ Dashboard│  │  Staff │  │  Admin      │ │   │
│  │  │ Portal  │  │ (Mgmt)   │  │  App   │  │  Settings   │ │   │
│  │  └─────────┘  └──────────┘  └────────┘  └─────────────┘ │   │
│  └──────────────────────────────────────────────────────────┘   │
└──────────────────────────────────────────────────────────────────┘
                           ↓ (API Calls)
┌──────────────────────────────────────────────────────────────────┐
│                    API Layer (Django REST)                        │
│              http://localhost:8000/api/                           │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────────────┐   │
│  │ Auth     │ │ Rooms    │ │Complaints│ │ Staff & Tasks    │   │
│  │ Endpoints│ │ & Bookings│ │Analytics │ │ Payment & Misc   │   │
│  └──────────┘ └──────────┘ └──────────┘ └──────────────────┘   │
└──────────────────────────────────────────────────────────────────┘
                           ↓
┌──────────────────────────────────────────────────────────────────┐
│                  Business Logic Layer                             │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  Serializers, Views, Permissions                         │   │
│  │  - Roommate Matching Algorithm                           │   │
│  │  - Smart Complaint Triage (AI-lite)                      │   │
│  │  - Duplicate Detection                                   │   │
│  │  - Auto-Escalation Logic (Celery Tasks)                  │   │
│  │  - SLA Timer Calculation                                 │   │
│  └──────────────────────────────────────────────────────────┘   │
└──────────────────────────────────────────────────────────────────┘
                           ↓
┌──────────────────────────────────────────────────────────────────┐
│                  Data Layer (PostgreSQL)                          │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────────────┐   │
│  │ Users    │ │ Rooms &  │ │Complaints│ │ Payments &       │   │
│  │ & Auth   │ │ Bookings │ │Analytics │ │ Escalations      │   │
│  └──────────┘ └──────────┘ └──────────┘ └──────────────────┘   │
└──────────────────────────────────────────────────────────────────┘
```

---

## Database Schema (ER Diagram)

```
┌─────────────────────────────────────────────────────────────────────┐
│                     USER (Authentication)                            │
├─────────────────────────────────────────────────────────────────────┤
│ id (PK)            │ BigAutoField                                     │
│ email              │ EmailField (unique)                              │
│ first_name         │ CharField                                        │
│ last_name          │ CharField                                        │
│ phone              │ CharField                                        │
│ user_type          │ CharField (student / staff / admin)              │
│ is_active          │ BooleanField                                     │
│ created_at         │ DateTimeField (auto_now_add)                     │
│ updated_at         │ DateTimeField (auto_now)                         │
└─────────────────────────────────────────────────────────────────────┘
         │                           │                    │
         ├─→ STUDENT                 ├─→ STAFF          └─→ ADMIN
         │                           │
    ┌────────────────┐          ┌──────────────┐
    │ Major/Year     │          │ Department   │
    │ Sleep Schedule │          │ Availability │
    └────────────────┘          └──────────────┘


┌─────────────────────────────────────────────────────────────────────┐
│                          ROOM                                        │
├─────────────────────────────────────────────────────────────────────┤
│ id (PK)            │ BigAutoField                                     │
│ room_number        │ CharField (unique)                               │
│ floor              │ IntegerField                                     │
│ capacity           │ IntegerField (1-4)                               │
│ price_per_month    │ DecimalField                                     │
│ amenities          │ JSONField (wifi, ac, attached_bath, etc.)        │
│ status             │ CharField (available / occupied / maintenance)   │
│ created_at         │ DateTimeField                                    │
│ updated_at         │ DateTimeField                                    │
└─────────────────────────────────────────────────────────────────────┘
         │
         └─→ BOOKING
            ├─ student_id (FK → USER)
            ├─ room_id (FK → ROOM)
            ├─ check_in_date
            ├─ check_out_date
            ├─ status (active / cancelled / completed)
            └─ created_at


┌─────────────────────────────────────────────────────────────────────┐
│              ROOMMATE_PREFERENCE                                     │
├─────────────────────────────────────────────────────────────────────┤
│ id (PK)            │ BigAutoField                                     │
│ student_id (FK)    │ ForeignKey → USER                                │
│ preferred_major    │ CharField (array)                                │
│ preferred_year     │ IntegerField (array)                             │
│ sleep_schedule     │ CharField (early_bird / night_owl / flexible)    │
│ no_smoking         │ BooleanField                                     │
│ no_visitors        │ BooleanField                                     │
│ study_hours        │ CharField (quiet / flexible)                     │
│ compatibility_score│ DecimalField (0-100) [Calculated]                │
│ created_at         │ DateTimeField                                    │
└─────────────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────────────┐
│                      COMPLAINT                                       │
├─────────────────────────────────────────────────────────────────────┤
│ id (PK)            │ BigAutoField                                     │
│ student_id (FK)    │ ForeignKey → USER (who filed)                    │
│ room_id (FK)       │ ForeignKey → ROOM                                │
│ title              │ CharField                                        │
│ description        │ TextField                                        │
│ category           │ CharField (plumbing/electrical/cleaning/etc)     │
│ priority           │ CharField (low/medium/high/critical)             │
│ status             │ CharField (open/in_progress/resolved/rejected)   │
│ assigned_to (FK)   │ ForeignKey → USER (staff member)                 │
│ photo              │ ImageField (URL)                                 │
│ created_at         │ DateTimeField                                    │
│ resolved_at        │ DateTimeField (nullable)                         │
│ resolution_notes   │ TextField                                        │
│ before_photo       │ ImageField (proof by staff)                      │
│ after_photo        │ ImageField (proof by staff)                      │
│ student_confirmed  │ BooleanField (proof workflow)                    │
│ escalation_level   │ IntegerField (0=none, 1=manager, 2=director)     │
│ escalated_at       │ DateTimeField (nullable)                         │
│ sla_due            │ DateTimeField (48h from creation)                │
└─────────────────────────────────────────────────────────────────────┘
         │
         └─→ COMPLAINT_UPDATE (Changelog)
            ├─ complaint_id (FK)
            ├─ action_type (status_change / assigned / escalated)
            ├─ old_value
            ├─ new_value
            ├─ timestamp
            └─ updated_by (FK → USER)


┌─────────────────────────────────────────────────────────────────────┐
│                      PAYMENT                                         │
├─────────────────────────────────────────────────────────────────────┤
│ id (PK)            │ BigAutoField                                     │
│ student_id (FK)    │ ForeignKey → USER                                │
│ booking_id (FK)    │ ForeignKey → BOOKING (optional)                  │
│ amount             │ DecimalField                                     │
│ due_date           │ DateField                                        │
│ paid_date          │ DateField (nullable)                             │
│ payment_method     │ CharField (cash/card/online)                     │
│ status             │ CharField (pending/paid/overdue/cancelled)       │
│ late_fee           │ DecimalField (auto-calculated after due_date)    │
│ receipt_url        │ CharField (generated PDF link)                   │
│ notes              │ TextField                                        │
│ created_at         │ DateTimeField                                    │
│ updated_at         │ DateTimeField                                    │
└─────────────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────────────┐
│                  ESCALATION (Auto-triggered)                         │
├─────────────────────────────────────────────────────────────────────┤
│ id (PK)            │ BigAutoField                                     │
│ complaint_id (FK)  │ ForeignKey → COMPLAINT                           │
│ escalation_level   │ IntegerField (1=manager, 2=director)             │
│ escalated_by (FK)  │ ForeignKey → USER (system or who triggered)      │
│ escalated_to (FK)  │ ForeignKey → USER (assigned to)                  │
│ reason             │ CharField (48h_timeout / manual / severity)      │
│ escalated_at       │ DateTimeField                                    │
│ resolved_at        │ DateTimeField (nullable)                         │
│ notes              │ TextField                                        │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Key Algorithms

### 1. Roommate Matching Score
```
match_score = (course_match * 30) + 
              (year_match * 30) + 
              (sleep_schedule_match * 25) + 
              (dealbreaker_check * 15)

where:
  - course_match: 100 if same major, 50 if related, 0 if different
  - year_match: 100 if same year, 50 if 1 year apart, 0 otherwise
  - sleep_schedule_match: 100 if compatible, 0 if conflicting
  - dealbreaker_check: 0 if any dealbreaker violated, 100 otherwise
```

### 2. Smart Complaint Triage
```
priority = keyword_priority(keywords) + 
           historical_urgency(category, location) +
           escalation_factor(days_unresolved)

Categories (auto-detected by keywords):
  - "tap", "pipe", "water" → plumbing
  - "light", "outlet", "wire" → electrical
  - "dirty", "dust", "trash" → cleaning
  - "lock", "thief", "broken door" → security
  - else → other
```

### 3. Duplicate Detection
```
duplicate_score = (title_similarity * 0.3) +
                  (category_match * 0.3) +
                  (room_proximity * 0.2) +
                  (recency * 0.2)

If duplicate_score > 0.7, flag as duplicate and suggest merging
```

### 4. Auto-Escalation (Celery Task)
```
Every 1 hour:
  - Find complaints with status="open" and created_at < now - 48h
  - Escalate to manager
  - Send notification email
  - Update escalation_level, escalated_at, escalated_to
  - Log in ESCALATION table
```

---

## API Response Structure

All API responses follow this format:

### Success Response
```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "Room 101",
    ...
  },
  "message": "Resource created successfully",
  "timestamp": "2024-01-15T10:30:00Z"
}
```

### Error Response
```json
{
  "success": false,
  "errors": {
    "field_name": ["Error message"]
  },
  "message": "Validation failed",
  "status_code": 400
}
```

### Paginated Response
```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "count": 100,
    "next": "http://api.example.com/api/complaints/?page=2",
    "previous": null,
    "total_pages": 10
  }
}
```

---

## File Storage

- **Profile Images**: `/media/users/`
- **Complaint Photos**: `/media/complaints/`
- **Proof Photos (before/after)**: `/media/complaints/proof/`
- **Receipts**: `/media/receipts/`

For production, use AWS S3 or similar cloud storage.

---

## Performance Considerations

1. **Database Indexes**:
   - `COMPLAINT.status, created_at` (for dashboard queries)
   - `COMPLAINT.student_id` (for user's complaints)
   - `BOOKING.room_id, check_in_date` (for occupancy)
   - `PAYMENT.student_id, due_date` (for overdue tracking)

2. **Caching**:
   - Cache room availability (5 min TTL)
   - Cache user preferences (10 min TTL)
   - Cache dashboard stats (15 min TTL)

3. **Async Tasks** (Celery):
   - Auto-escalation check (hourly)
   - Email notifications (on-demand)
   - PDF receipt generation (on-demand)

---

## Security Considerations

- **Authentication**: JWT tokens with 24h expiry
- **Authorization**: Role-based access control (RBAC)
- **Data Validation**: DRF serializers with custom validators
- **Image Upload**: Validate MIME types, limit file size (5MB)
- **Rate Limiting**: Throttle API endpoints (100 req/hour for anonymous)
- **SQL Injection**: Django ORM prevents parameterized queries
- **CORS**: Allow only trusted origins

---

## Technology Stack Details

| Component | Technology | Reason |
|-----------|-----------|--------|
| Web Framework | Django 4.2 | Mature, batteries-included |
| REST API | DRF | Industry standard |
| Database | PostgreSQL | ACID compliance, JSON support |
| ORM | Django ORM | Built-in, secure |
| Task Queue | Celery + Redis | Async task processing |
| Frontend Framework | React 18 | Component-based, fast |
| State Management | Redux Toolkit | Predictable state |
| HTTP Client | Axios | Promise-based, easy interceptors |
| Charts | Recharts | React-friendly, interactive |
| UI Framework | Material-UI | Professional, accessible |

---

## Deployment Architecture (Future)

```
┌──────────────────────────────────────────────────┐
│         Cloudflare / AWS CloudFront              │
│         (CDN + DDoS Protection)                  │
└───────────────────────┬──────────────────────────┘
                        │
        ┌───────────────┴───────────────┐
        │                               │
┌───────▼────────┐            ┌────────▼────────┐
│  React App     │            │  Django API      │
│  (AWS S3 +     │            │  (AWS ECS /      │
│   CloudFront)  │            │   Lambda)        │
└────────────────┘            │                  │
                              │  ┌─────────────┐ │
                              │  │ PostgreSQL  │ │
                              │  │ (RDS)       │ │
                              │  └─────────────┘ │
                              │  ┌─────────────┐ │
                              │  │ Redis       │ │
                              │  │ (ElastiCache)
                              │  └─────────────┘ │
                              └──────────────────┘
```

---

For detailed API specifications, see [API.md](API.md).
For feature specifications, see [FEATURES.md](FEATURES.md).
