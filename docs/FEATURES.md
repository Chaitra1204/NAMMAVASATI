# Feature Specifications

## Core Features

### 1. Student Portal

#### 1.1 Room Browsing & Filtering
- **List all available rooms** with real-time availability
- **Filters**: 
  - Floor number
  - Capacity (1/2/3/4 person)
  - Price range
  - Amenities (WiFi, AC, Attached bath, etc.)
  - Room type (single/double/shared)
- **Room details page**:
  - Photos gallery
  - Amenities list
  - Current occupants (name, major, year)
  - Complaint history (resolved issues on this room)
  - Booking history
  - Reviews/ratings (optional)

#### 1.2 Room Booking
- **Select dates**: Check-in and check-out
- **Confirm booking** with instant confirmation
- **Payment integration**: Link to payment
- **Booking receipt** (email + download)
- **Cancel booking** with refund policy info
- **View my bookings**: List active and past bookings

#### 1.3 Roommate Preferences
- **Set preferences once**:
  - Preferred course/major (multi-select)
  - Preferred year (checkbox)
  - Sleep schedule (early bird, night owl, flexible)
  - Dealbreakers (smoking, visitors, study hours)
- **Edit anytime**
- **Matching algorithm** recommends compatible roommates
- **Match score explanation**: "85% match because same year + similar sleep"

#### 1.4 File Complaints
- **Complaint form**:
  - Title (auto-suggesting from history)
  - Description
  - Category (auto-suggested by keywords, user can override)
  - Photo upload (1-5 images)
  - Urgency level (optional user input)
- **Duplicate detection**:
  - If similar complaint exists: "This issue already exists in Room 203—join thread?"
  - Option to link to existing complaint
- **Instant confirmation** with complaint ID
- **Email notification** with complaint details

#### 1.5 Complaint Tracking
- **List my complaints**:
  - Status badges (open, in_progress, resolved, rejected)
  - Filter by status, category, date
  - Sort by date, priority, status
- **Complaint details page**:
  - Full details, description, photos
  - **Timeline view**:
    - Created timestamp
    - Auto-categorized + priority set
    - Assigned to staff (name, contact)
    - Status changes
    - Escalation alerts (if escalated)
  - **SLA timer**:
    - "Time remaining: 35 hours 24 minutes"
    - Visual progress bar
    - Escalation warning if >48h
  - **Assigned staff details**:
    - Name, department, contact
  - **Proof workflow**:
    - Before/after photos once staff marks resolved
    - "Confirm resolution" or "Request reopen" buttons
    - Student feedback text box

#### 1.6 Payment Tracking
- **View due payments**:
  - Amount, due date
  - Status (pending, paid, overdue)
  - Days remaining / days overdue
  - Late fee calculation
- **Mark as paid**:
  - Payment method selection (cash, card, online)
  - Transaction ID input
  - Receipt auto-generated & downloadable
- **Payment history**: Table of past payments with links to receipts
- **Late fee rules**: Clearly displayed (e.g., "₹50/day after due date")
- **Reminders**: Email notifications 5 days before due date

---

### 2. Management Dashboard (Admin/Manager)

#### 2.1 Real-time Occupancy Dashboard
- **Key metrics**:
  - Total rooms: 100
  - Occupied: 85 (85%)
  - Available: 15
  - Available beds: 15
  - Total students: 170
- **Occupancy by floor**: Bar chart / pie chart
- **Floor-wise list**:
  - Floor 1: 20/22 (90%)
  - Floor 2: 18/20 (90%)
  - Floor 3: 17/19 (89%)
  - Etc.
- **Search/filter** by room number, status

#### 2.2 Complaint Priority Queue
- **List all complaints** with:
  - ID, room, title, category, priority (color-coded)
  - Status (open/in_progress/resolved)
  - Days open (and SLA timer)
  - Assigned staff (or "Unassigned")
  - Escalation indicator (🔴 if escalated)
- **Filters**:
  - Status (open, in_progress, resolved)
  - Category (plumbing, electrical, cleaning, security, other)
  - Priority (low, medium, high, critical)
  - Escalation status
  - Date range
- **Sorting**: By date, priority, days open (SLA), status
- **Bulk actions**:
  - Assign multiple to staff
  - Mark multiple as resolved
- **Complaint details modal**:
  - Full details, description, photos
  - Student contact info
  - Current assigned staff + reassign option
  - Status change dropdown
  - Notes field
  - Before/after photos (if resolved)

#### 2.3 Staff Assignment Workflow
- **View all staff** with:
  - Name, department, phone, email
  - Current task count
  - Average resolution time
  - Performance rating
  - Status (available/busy/offline)
- **Assign complaint**:
  - Auto-suggest best staff (based on category expertise + workload)
  - Manual selection
  - Send notification to staff
- **Reassign** if needed
- **Staff workload view**: Dashboard showing tasks per staff member

#### 2.4 Payment Tracking & Analytics
- **Payment overview**:
  - Total pending: ₹300,000 (25 students)
  - Total overdue: ₹96,000 (8 students, overdue 5-30 days)
  - Late fees collected this month: ₹4,200
- **Overdue list**:
  - Student name, room, amount, days overdue
  - Payment method options
  - Email reminder button
- **Payment history**: Searchable table with filters
- **Export**: Download payment records (CSV/Excel) for accounting

#### 2.5 Escalation Management
- **Escalation alerts**:
  - "3 complaints escalated—requires attention"
  - List of escalated complaints
  - Escalation reason (48h timeout / manual / severity)
  - Escalated to (director/manager name)
- **Escalation timeline**:
  - When escalated
  - Who escalated
  - Current status
  - Time in escalated state
- **Resolve escalation**: Mark resolved + update escalation status

---

### 3. Analytics Heatmap Dashboard

#### 3.1 Complaint Heatmap
- **Visual floor map**:
  - Each floor shows rooms as grid
  - Color intensity = complaint frequency / severity
  - Red = high complaints, Yellow = medium, Green = low
  - Click room to see complaint details
- **Heatmap by complaint type**:
  - Separate views for plumbing, electrical, cleaning, security
- **Temporal heatmap**:
  - View by week/month/year
  - Identify seasonal patterns

#### 3.2 Recurring Issues Report
- **Table of top issues this month**:
  - Rank, category, issue type, count, %
  - Avg resolution time
  - Affected rooms list
  - Example: "Tap leaks" (8 occurrences, 24h avg resolution)
- **Trends**: 
  - Compare this month vs last month
  - Identify increasing issues
  - Seasonal patterns
- **Export**: Download as CSV

#### 3.3 Staff Performance Analytics
- **Staff performance table**:
  - Name, department
  - Total complaints resolved
  - Avg resolution time
  - On-time SLA compliance % (e.g., 95%)
  - Customer satisfaction (if students rate)
  - Current workload
- **Trending**: Best performers, needs improvement
- **Export report**: For HR / performance review

#### 3.4 Overall Dashboard Metrics
- **This month**:
  - Total complaints: 40
  - Resolved: 35 (87.5%)
  - Escalated: 3
  - Avg resolution time: 28.5 hours
  - % resolved within SLA: 92.5%
- **Trends**: 📈 / 📉 vs last month
- **Goal tracking**: If target is 95% on-time, show progress

---

### 4. Role-Based Staff App

#### 4.1 Staff Dashboard
- **My tasks** (auto-filtered to assigned complaints):
  - Quick view: Priority, room, title, days open, SLA timer
  - "Start work" button → marks as "in_progress"
- **Unassigned tasks** (optional, for supervisors):
  - New complaints waiting assignment
  - Suggestion: assign based on expertise

#### 4.2 Task Management Workflow
- **Task details page**:
  - Complaint info, student contact, room location
  - SLA timer (large, countdown style)
  - "Start work", "Upload proof", "Mark complete"
- **Photo upload**:
  - Before photo (condition at time of visit)
  - After photo (after fix applied)
  - Notes field
  - "Submit resolution" button
- **Status updates**: Dropdown or buttons for status changes
- **Mobile-friendly**: Responsive design for field staff using phones

#### 4.3 Notifications
- **In-app notifications**:
  - New task assigned
  - Escalation alert
  - SLA warning (4h remaining)
- **Push notifications** (optional): For mobile devices
- **Email notifications**: Daily task summary

---

## Novelty Features

### 1. Smart Complaint Triage

#### 1.1 Auto-Categorization
- **Keywords-based detection**:
  - "tap", "pipe", "water", "leaking", "drain" → **plumbing**
  - "light", "switch", "outlet", "wire", "spark" → **electrical**
  - "dirt", "dust", "trash", "floor", "garbage" → **cleaning**
  - "door", "lock", "broken window", "gate", "security" → **security**
  - Else → **other**
- **User can override**: If auto-detection wrong, student/admin can change
- **Learning**: Track corrections to improve algorithm

#### 1.2 Priority Ranking (AI-Lite)
```
priority_score = keyword_weight +
                 historical_frequency_in_location +
                 escalation_multiplier

keyword_weight:
  - "broken", "not working", "urgent" → +20 points
  - "leaking", "water damage" → +15 points
  - "smell", "pest", "security" → +25 points
  
historical_frequency:
  - If same category + room had 3+ recent issues → +10 points
  - If location-wide issue → +15 points

escalation_multiplier:
  - If days_unresolved > 48 → +30 points (critical)
  - If days_unresolved > 24 → +15 points (high)

Result: Low (<30), Medium (30-60), High (60-80), Critical (>80)
```

#### 1.3 Duplicate Detection
```
duplicate_score = title_similarity * 0.3 +
                  category_match * 0.3 +
                  location_proximity * 0.2 +
                  recency * 0.2

title_similarity: Using fuzzy matching (e.g., Levenshtein distance)
  - "tap leaking" vs "faucet leak" → 0.85 match
  - Threshold: >0.7 is similar

category_match:
  - Exact category match: 1.0
  - Related categories: 0.6
  - Different categories: 0.0

location_proximity:
  - Same room: 1.0
  - Adjacent room: 0.5
  - Same floor: 0.3
  - Different floor: 0.1

recency:
  - Created in last 7 days: 1.0
  - 7-14 days: 0.7
  - 14+ days: 0.3

If duplicate_score > 0.7:
  - Flag as "Potential duplicate"
  - Suggest: "This issue already exists in Room 203—join thread?"
  - Student can choose to link or create new
```

#### 1.4 UI/UX for Smart Triage
- **When filing complaint**:
  - System shows category suggestion (user can accept/change)
  - Priority indicator appears (with reasoning)
  - If duplicate detected: Modal with suggestion + option to link
- **In dashboard**:
  - "Smart Triage Status": ✅ Auto-categorized, ⚠️ User override, ❓ Unclear
  - Confidence score: "Category confidence: 92%"

---

### 2. SLA + Transparency Layer

#### 2.1 SLA Timer
- **Visual countdown**:
  - Large, easy-to-read timer
  - Countdown: "35h 24m remaining"
  - Progress bar (color-coded: green → yellow → red)
  - Estimated escalation time: "Escalates in 13h if unresolved"
- **Escalation threshold**: 48 hours (configurable by admin)
- **Auto-escalation**: Happens automatically at 48h mark

#### 2.2 Transparency Dashboard
- **Complaint status card** shows:
  1. **Status badge**: "Open" / "In Progress" / "Resolved" / "Closed"
  2. **Assigned staff**: "Ramesh Kumar, Maintenance" (with contact)
  3. **SLA timer**: "35h 24m remaining" with visual bar
  4. **Escalation level**: "Not escalated" / "Escalated to Manager" / "Escalated to Director"
  5. **Timeline events** (clickable):
     - Created: Jan 15, 10:30 AM
     - Category set: "Plumbing" (auto-detected, 92% confidence)
     - Priority set: "High" (keyword-based)
     - Assigned to: "Ramesh Kumar" (Jan 15, 11:00 AM)
     - SLA warning: "24h remaining" (Jan 16, 10:30 AM)

#### 2.3 Resolution Proof Workflow
- **Staff uploads proof**:
  - Before photo (condition at arrival)
  - After photo (after repair)
  - Resolution notes (what was done)
  - Status auto-changes to "Resolved"
- **Student notification**:
  - Email: "Your complaint #42 has been resolved. Please confirm."
  - In-app notification with link
- **Student confirmation page**:
  - Display: Before/after photos side-by-side
  - Buttons: "✅ Confirm resolved" / "❌ Not resolved, reopen"
  - Feedback text box: "Tell us if this fixed your issue"
  - Submission sends feedback to staff
- **If rejected (reopen)**:
  - Status goes back to "Open"
  - Assigned staff gets notified
  - SLA timer resets
  - Escalation risk increases

#### 2.4 Accountability
- **Audit trail**:
  - Every action logged: who, what, when
  - Student can see all updates in real-time
- **Predictability**:
  - Student knows: who's assigned, when to expect resolution, what to do
  - Management knows: bottlenecks, which staff are slow, which categories are problematic

---

### 3. Heatmap & Analytics Dashboard

#### 3.1 Visual Heatmap
- **Floor-wise visualization**:
  - Grid showing each room
  - Color intensity = complaint density
  - Red zones: high complaints
  - Green zones: low complaints
- **Clickable rooms**: Show complaint list for that room
- **Time-based view**: Filter by week/month/year

#### 3.2 Top Recurring Issues
- **Auto-identified patterns**:
  - "Tap leaks in Bathrooms" (8 cases, concentrated on Floor 2-3)
  - "Light bulb replacement" (6 cases, uniform distribution)
  - "AC not cooling" (5 cases, seasonal trend)
- **Actionable insights**:
  - "Floor 3 plumbing issues increasing—consider preventive maintenance"
  - "Staff average resolution: 28.5h, but electrical issues take 45h—need specialized staff?"
- **Export**: CSV with data for deeper analysis

#### 3.3 SLA Compliance Report
- **% of complaints resolved within 48h SLA**:
  - Overall: 92.5%
  - By category: Plumbing 89%, Electrical 95%, Cleaning 98%, Security 85%
  - By staff: Ramesh 94%, Suresh 88%, Priya 96%
- **Trend**: Show if improving or declining over time

#### 3.4 Staff Performance
- **Leaderboard**:
  - Avg resolution time (lower is better)
  - Total resolved
  - SLA compliance %
  - Customer satisfaction (if ratings enabled)
- **Bottleneck detection**:
  - "Electrical complaints take 2x longer—training needed?"
  - "Ramesh overloaded: 15 open tasks"

---

### 4. Role-Based Staff App

#### 4.1 Staff Features
- **Task queue** (mobile-optimized):
  - List of assigned complaints with SLA timers
  - "Start work" button
- **On-site workflow**:
  - Open complaint details on phone
  - Take before photo (camera integration)
  - Fix the issue
  - Take after photo
  - Add notes
  - "Mark resolved" button
  - System sends notifications to student + manager
- **Status tracking**: Real-time updates visible to student + admin

#### 4.2 Dashboard for Supervisors
- **Staff workload**:
  - Assign complaints to available staff
  - View task distribution
  - Reassign if needed
- **Performance dashboard**: See metrics for each staff member

---

## Additional Features (Bonus)

### Payment Gateway Integration (If Time Permits)
- **Integrate Razorpay / Stripe**:
  - Student can pay online from portal
  - Auto-receipt generation
  - Automated reminders (emails)
- **Fallback**: "Mark as paid" for manual/cash payments

### Roommate Matching Refinement
- **Algorithm improvements**:
  - Consider past roommates (if available)
  - Learning from unmatched pairs (why didn't they work out?)
  - Feedback loop: "How compatible is your roommate?" survey

### Email Notifications
- Complaint filed confirmation
- Assignment notification
- SLA warnings (24h, 12h remaining)
- Escalation alerts
- Resolution confirmation + proof
- Payment due / late warnings
- Daily staff task digest

### SMS Notifications (Optional)
- Critical complaints
- SLA warnings
- Payment reminders

---

## Scope Prioritization (Hackathon)

### ✅ Must Ship
1. Student room browsing + booking
2. Complaint filing + photo
3. Smart triage (auto-categorize + priority)
4. Duplicate detection
5. Occupancy dashboard
6. Complaint queue
7. Staff assignment
8. SLA timer + auto-escalation (48h)
9. Payment tracking
10. Basic analytics

### 🎯 Nice to Have (If Time)
1. Proof workflow (before/after + confirmation)
2. Heatmap visualization
3. Staff app + status updates
4. Recurring issues report
5. Performance metrics

### 🚀 Post-Hackathon
1. Payment gateway integration
2. SMS notifications
3. Advanced matching algorithm
4. Rating/feedback system
5. Mobile app (native iOS/Android)

---

For API details, see [API.md](API.md).
For architecture, see [ARCHITECTURE.md](ARCHITECTURE.md).
