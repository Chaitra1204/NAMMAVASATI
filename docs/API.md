# API Documentation

## Base URL
```
http://localhost:8000/api/
```

## Authentication
All endpoints (except login/register) require JWT authentication:
```
Authorization: Bearer <token>
```

---

## Endpoints Overview

| Category | Endpoint | Method | Auth Required |
|----------|----------|--------|---------------|
| **Auth** | `/auth/register/` | POST | ❌ |
| | `/auth/login/` | POST | ❌ |
| | `/auth/logout/` | POST | ✅ |
| | `/auth/refresh/` | POST | ❌ |
| **Users** | `/users/me/` | GET | ✅ |
| | `/users/{id}/` | GET | ✅ |
| | `/users/{id}/update/` | PUT | ✅ |
| **Rooms** | `/rooms/` | GET | ✅ |
| | `/rooms/` | POST | ✅ (Admin only) |
| | `/rooms/{id}/` | GET | ✅ |
| | `/rooms/{id}/` | PUT | ✅ (Admin only) |
| **Bookings** | `/bookings/` | GET | ✅ |
| | `/bookings/` | POST | ✅ |
| | `/bookings/{id}/` | GET | ✅ |
| | `/bookings/{id}/cancel/` | POST | ✅ |
| **Complaints** | `/complaints/` | GET | ✅ |
| | `/complaints/` | POST | ✅ |
| | `/complaints/{id}/` | GET | ✅ |
| | `/complaints/{id}/update/` | PUT | ✅ |
| | `/complaints/{id}/assign/` | POST | ✅ (Staff only) |
| | `/complaints/{id}/resolve/` | POST | ✅ (Staff only) |
| **Payments** | `/payments/` | GET | ✅ |
| | `/payments/` | POST | ✅ |
| | `/payments/{id}/` | GET | ✅ |
| | `/payments/{id}/receipt/` | GET | ✅ |
| **Analytics** | `/analytics/dashboard/` | GET | ✅ (Admin only) |
| | `/analytics/heatmap/` | GET | ✅ (Admin only) |
| | `/analytics/top-issues/` | GET | ✅ (Admin only) |

---

## Detailed Endpoints

### Authentication

#### Register Student
```
POST /auth/register/
Content-Type: application/json

{
  "email": "student@example.com",
  "first_name": "John",
  "last_name": "Doe",
  "phone": "+91-9876543210",
  "password": "SecurePassword123",
  "user_type": "student",
  "major": "Computer Science",
  "year": 2
}

Response: 201 Created
{
  "success": true,
  "data": {
    "id": 1,
    "email": "student@example.com",
    "first_name": "John",
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
    "refresh_token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
  }
}
```

#### Login
```
POST /auth/login/
Content-Type: application/json

{
  "email": "student@example.com",
  "password": "SecurePassword123"
}

Response: 200 OK
{
  "success": true,
  "data": {
    "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
    "refresh_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
    "user": {
      "id": 1,
      "email": "student@example.com",
      "user_type": "student"
    }
  }
}
```

---

### Rooms

#### List Rooms (with Filters)
```
GET /rooms/?status=available&floor=2&max_price=15000

Response: 200 OK
{
  "success": true,
  "data": [
    {
      "id": 1,
      "room_number": "201",
      "floor": 2,
      "capacity": 2,
      "price_per_month": 12000,
      "amenities": ["WiFi", "AC", "Attached Bathroom"],
      "status": "available",
      "current_occupants": 1,
      "available_beds": 1
    }
  ],
  "pagination": {
    "count": 45,
    "next": "http://localhost:8000/api/rooms/?page=2",
    "total_pages": 5
  }
}
```

#### Get Room Details
```
GET /rooms/1/

Response: 200 OK
{
  "success": true,
  "data": {
    "id": 1,
    "room_number": "201",
    "floor": 2,
    "capacity": 2,
    "price_per_month": 12000,
    "amenities": ["WiFi", "AC", "Attached Bathroom"],
    "status": "available",
    "current_occupants": [
      {
        "id": 2,
        "name": "Jane Smith",
        "major": "Electronics",
        "year": 3
      }
    ],
    "complaints_history": [
      {
        "id": 10,
        "title": "Broken AC",
        "category": "electrical",
        "status": "resolved",
        "created_at": "2024-01-10T10:00:00Z"
      }
    ]
  }
}
```

---

### Bookings

#### Create Booking
```
POST /bookings/
Content-Type: application/json

{
  "room_id": 1,
  "check_in_date": "2024-02-01",
  "check_out_date": "2025-01-31"
}

Response: 201 Created
{
  "success": true,
  "data": {
    "id": 5,
    "room_id": 1,
    "student_id": 1,
    "status": "active",
    "check_in_date": "2024-02-01",
    "check_out_date": "2025-01-31",
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

#### Get My Bookings
```
GET /bookings/

Response: 200 OK
{
  "success": true,
  "data": [
    {
      "id": 5,
      "room": {
        "id": 1,
        "room_number": "201",
        "floor": 2
      },
      "status": "active",
      "check_in_date": "2024-02-01",
      "check_out_date": "2025-01-31"
    }
  ]
}
```

---

### Complaints

#### File Complaint
```
POST /complaints/
Content-Type: multipart/form-data

{
  "room_id": 1,
  "title": "Tap is leaking",
  "description": "The washbasin tap is leaking continuously",
  "photo": <binary image data>
}

Response: 201 Created
{
  "success": true,
  "data": {
    "id": 42,
    "room_id": 1,
    "student_id": 1,
    "title": "Tap is leaking",
    "category": "plumbing",
    "priority": "high",
    "status": "open",
    "photo_url": "http://localhost:8000/media/complaints/tap_leak.jpg",
    "created_at": "2024-01-15T10:30:00Z",
    "sla_due": "2024-01-17T10:30:00Z",
    "sla_remaining_hours": 48,
    "escalation_level": 0,
    "assigned_to": null,
    "duplicate_warning": {
      "is_duplicate": false,
      "similar_complaints": []
    }
  }
}
```

#### Get My Complaints
```
GET /complaints/?status=open

Response: 200 OK
{
  "success": true,
  "data": [
    {
      "id": 42,
      "title": "Tap is leaking",
      "category": "plumbing",
      "priority": "high",
      "status": "open",
      "created_at": "2024-01-15T10:30:00Z",
      "assigned_to": {
        "id": 3,
        "name": "Ramesh Kumar",
        "phone": "+91-9999999999"
      },
      "sla_due": "2024-01-17T10:30:00Z",
      "escalation_level": 0
    }
  ],
  "pagination": { ... }
}
```

#### Get Complaint Details (with Timeline)
```
GET /complaints/42/

Response: 200 OK
{
  "success": true,
  "data": {
    "id": 42,
    "room_id": 1,
    "title": "Tap is leaking",
    "description": "The washbasin tap is leaking continuously",
    "category": "plumbing",
    "priority": "high",
    "status": "open",
    "photo_url": "http://localhost:8000/media/complaints/tap_leak.jpg",
    "created_at": "2024-01-15T10:30:00Z",
    "sla_due": "2024-01-17T10:30:00Z",
    "sla_remaining_hours": 35.5,
    "assigned_to": {
      "id": 3,
      "name": "Ramesh Kumar",
      "department": "Maintenance",
      "phone": "+91-9999999999"
    },
    "escalation_level": 0,
    "escalated_at": null,
    "timeline": [
      {
        "timestamp": "2024-01-15T10:30:00Z",
        "action": "created",
        "message": "Complaint filed by student",
        "details": { "category_detected": "plumbing", "priority_set": "high" }
      },
      {
        "timestamp": "2024-01-15T11:00:00Z",
        "action": "assigned",
        "message": "Assigned to Ramesh Kumar",
        "details": { "assigned_by": "admin", "reason": "best_match" }
      }
    ],
    "before_photo": null,
    "after_photo": null,
    "resolution_notes": null,
    "student_confirmed": null
  }
}
```

#### Assign Complaint to Staff
```
POST /complaints/42/assign/
Content-Type: application/json

{
  "staff_id": 3,
  "priority": "high"
}

Response: 200 OK
{
  "success": true,
  "data": {
    "id": 42,
    "assigned_to": {
      "id": 3,
      "name": "Ramesh Kumar"
    },
    "status": "in_progress",
    "assigned_at": "2024-01-15T11:00:00Z"
  }
}
```

#### Resolve Complaint (with Proof)
```
POST /complaints/42/resolve/
Content-Type: multipart/form-data

{
  "before_photo": <binary image>,
  "after_photo": <binary image>,
  "resolution_notes": "Fixed the tap washer"
}

Response: 200 OK
{
  "success": true,
  "data": {
    "id": 42,
    "status": "resolved",
    "resolved_at": "2024-01-16T14:00:00Z",
    "before_photo": "http://localhost:8000/media/complaints/proof/before.jpg",
    "after_photo": "http://localhost:8000/media/complaints/proof/after.jpg",
    "resolution_notes": "Fixed the tap washer",
    "student_confirmed": false
  }
}
```

#### Student Confirms Resolution
```
POST /complaints/42/confirm/
Content-Type: application/json

{
  "confirmed": true,
  "feedback": "Perfect work! Issue is fully resolved."
}

Response: 200 OK
{
  "success": true,
  "data": {
    "id": 42,
    "status": "closed",
    "student_confirmed": true,
    "student_feedback": "Perfect work! Issue is fully resolved.",
    "closed_at": "2024-01-16T14:30:00Z"
  }
}
```

---

### Payments

#### Get My Payments
```
GET /payments/

Response: 200 OK
{
  "success": true,
  "data": [
    {
      "id": 1,
      "student_id": 1,
      "amount": 12000,
      "due_date": "2024-02-01",
      "paid_date": null,
      "status": "pending",
      "days_overdue": 14,
      "late_fee": 600,
      "total_due": 12600,
      "payment_method": null,
      "created_at": "2024-01-01T00:00:00Z"
    }
  ]
}
```

#### Mark Payment as Paid
```
POST /payments/1/
Content-Type: application/json

{
  "payment_method": "card",
  "transaction_id": "txn_12345678"
}

Response: 200 OK
{
  "success": true,
  "data": {
    "id": 1,
    "status": "paid",
    "paid_date": "2024-01-15T10:30:00Z",
    "receipt_url": "http://localhost:8000/media/receipts/receipt_001.pdf"
  }
}
```

#### Download Receipt
```
GET /payments/1/receipt/

Response: 200 OK (PDF file)
[Binary PDF content]
```

---

### Analytics (Admin Only)

#### Dashboard Stats
```
GET /analytics/dashboard/

Response: 200 OK
{
  "success": true,
  "data": {
    "overview": {
      "total_rooms": 100,
      "occupied_rooms": 85,
      "occupancy_rate": 85.0,
      "available_beds": 15,
      "total_students": 170
    },
    "complaints": {
      "total_open": 12,
      "overdue": 3,
      "avg_resolution_time": 28.5,
      "by_category": {
        "plumbing": 5,
        "electrical": 3,
        "cleaning": 2,
        "security": 1,
        "other": 1
      }
    },
    "payments": {
      "total_pending": 25,
      "total_overdue": 8,
      "pending_amount": 300000,
      "overdue_amount": 96000
    },
    "escalations": {
      "pending_escalations": 3,
      "escalated_today": 1
    }
  }
}
```

#### Heatmap Data
```
GET /analytics/heatmap/

Response: 200 OK
{
  "success": true,
  "data": {
    "by_floor": [
      {
        "floor": 1,
        "total_complaints": 15,
        "categories": {
          "plumbing": 8,
          "electrical": 4,
          "cleaning": 2,
          "security": 1
        },
        "occupancy": 90
      },
      {
        "floor": 2,
        "total_complaints": 12,
        "categories": { ... },
        "occupancy": 85
      },
      {
        "floor": 3,
        "total_complaints": 8,
        "categories": { ... },
        "occupancy": 80
      }
    ],
    "by_room": [
      {
        "room_id": 1,
        "room_number": "101",
        "floor": 1,
        "total_complaints": 5,
        "priority_distribution": {
          "critical": 1,
          "high": 2,
          "medium": 2,
          "low": 0
        }
      }
    ]
  }
}
```

#### Top Recurring Issues
```
GET /analytics/top-issues/?time_period=month

Response: 200 OK
{
  "success": true,
  "data": {
    "period": "January 2024",
    "top_issues": [
      {
        "rank": 1,
        "category": "plumbing",
        "issue_type": "Tap leaks",
        "count": 8,
        "percentage": 20.0,
        "avg_resolution_time": 24.0,
        "rooms_affected": [1, 3, 5, 7, 10, 12, 15, 18]
      },
      {
        "rank": 2,
        "category": "electrical",
        "issue_type": "Light bulb replacement",
        "count": 6,
        "percentage": 15.0,
        "avg_resolution_time": 12.0,
        "rooms_affected": [2, 4, 6, 8, 11, 14]
      }
    ]
  }
}
```

---

## Error Responses

### 400 Bad Request
```json
{
  "success": false,
  "errors": {
    "email": ["Invalid email format"],
    "password": ["Password must be at least 8 characters"]
  },
  "message": "Validation failed",
  "status_code": 400
}
```

### 401 Unauthorized
```json
{
  "success": false,
  "message": "Authentication credentials were not provided",
  "status_code": 401
}
```

### 403 Forbidden
```json
{
  "success": false,
  "message": "You do not have permission to perform this action",
  "status_code": 403
}
```

### 404 Not Found
```json
{
  "success": false,
  "message": "Resource not found",
  "status_code": 404
}
```

### 500 Internal Server Error
```json
{
  "success": false,
  "message": "Internal server error",
  "status_code": 500
}
```

---

## Rate Limiting

- **Anonymous users**: 100 requests/hour
- **Authenticated users**: 1000 requests/hour
- **Admin users**: Unlimited

---

## Pagination

All list endpoints support pagination:
```
GET /complaints/?page=2&page_size=20

Response includes:
{
  "pagination": {
    "count": 100,           # Total items
    "page": 2,              # Current page
    "page_size": 20,        # Items per page
    "next": "...?page=3",   # Next page URL
    "previous": "...?page=1",
    "total_pages": 5
  }
}
```

Default: `page_size=20`, max `page_size=100`

---

For architecture details, see [ARCHITECTURE.md](ARCHITECTURE.md).
For feature specs, see [FEATURES.md](FEATURES.md).
