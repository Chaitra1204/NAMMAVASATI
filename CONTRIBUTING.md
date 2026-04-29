# Contributing to Nammavasati

## Getting Started

1. **Fork & Clone**
   ```bash
   git clone https://github.com/yourusername/nammavasati.git
   cd nammavasati
   ```

2. **Set Up Development Environment**
   - Follow [SETUP.md](docs/SETUP.md)

3. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Workflow

### Before Starting Work
1. Check [ROADMAP.md](docs/ROADMAP.md) for task assignment
2. Create an issue if one doesn't exist
3. Assign yourself to the issue

### Writing Code

#### Backend (Django)
- Follow Django best practices
- Use meaningful variable/function names
- Add docstrings to models and views
- Write tests for new features
- Format with `black`: `black backend/`
- Lint with `flake8`: `flake8 backend/`

#### Frontend (React)
- Use functional components with hooks
- Keep components small and focused
- Use meaningful prop names
- Add comments for complex logic
- Use Material-UI components consistently
- Format with Prettier (ESLint configured)

### Testing

#### Backend Tests
```bash
cd backend
pytest tests/
pytest tests/test_models.py -v  # Specific file
pytest tests/test_complaints.py::TestComplaintTriage  # Specific class
```

#### Frontend Tests
```bash
cd frontend
npm test
npm test -- --coverage  # With coverage
```

### Committing Changes

**Commit Message Format:**
```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Code style (formatting, etc.)
- `refactor`: Code refactor
- `test`: Adding tests
- `chore`: Maintenance

**Examples:**
```
feat(complaints): Add smart triage with duplicate detection
fix(bookings): Handle edge case for same-day checkouts
docs(api): Add endpoint examples for payments
```

**Branch naming:**
- Feature: `feature/smart-triage`
- Bug fix: `bugfix/payment-calculation`
- Documentation: `docs/api-setup`

### Pushing & Pull Request

1. **Push your branch**
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create a Pull Request**
   - Title: Same as commit message
   - Description:
     - What problem does this solve?
     - How did you test it?
     - Any breaking changes?
   - Link the related issue: `Fixes #123`

3. **Code Review**
   - Wait for at least 1 approval
   - Address feedback
   - Ensure CI/CD passes

4. **Merge**
   - Squash commits if needed
   - Delete branch after merge

---

## Code Standards

### Python/Django
- **Formatter**: Black (line length: 88)
- **Linter**: Flake8
- **Import sorter**: isort
- **Type hints**: Use for function arguments & returns (optional)

### JavaScript/React
- **Formatter**: Prettier
- **Linter**: ESLint
- **Style guide**: Follow Airbnb style guide

---

## Testing Guidelines

### Backend
- Test models, views, serializers, utilities
- Aim for >80% code coverage on critical paths
- Use factory-boy for test data
- Mock external services (S3, email, etc.)

### Frontend
- Test components with React Testing Library
- Focus on user interactions, not implementation
- Mock API calls with MSW (Mock Service Worker)
- Test edge cases and error states

---

## Documentation

### Code Comments
- Document complex algorithms
- Explain "why", not "what"
- Keep comments up-to-date

### Docstrings (Python)
```python
def create_complaint(room_id, title, description):
    """
    Create a new complaint for a room.
    
    Args:
        room_id (int): ID of the room
        title (str): Complaint title
        description (str): Detailed description
    
    Returns:
        Complaint: Created complaint object
    
    Raises:
        Room.DoesNotExist: If room not found
    """
```

### JSDoc (JavaScript)
```javascript
/**
 * Calculate roommate match score
 * @param {Object} student1 - First student preferences
 * @param {Object} student2 - Second student preferences
 * @returns {number} Match score 0-100
 */
function calculateMatchScore(student1, student2) { ... }
```

---

## Common Issues & Solutions

### Backend
- **Migration conflicts**: Coordinate with team, use `makemigrations --merge`
- **Database reset**: See SETUP.md for reset instructions
- **Celery not running**: Ensure Redis is running: `redis-server`

### Frontend
- **Port 3000 in use**: Change with `PORT=3001 npm start`
- **Module not found**: Clear cache: `rm -rf node_modules && npm install`
- **CORS errors**: Verify `ALLOWED_HOSTS` in Django settings

---

## Getting Help

1. **Check existing issues** for similar problems
2. **Ask in team chat** (Slack/Discord)
3. **Comment on PR** if stuck on feedback
4. **Pair program** with another team member

---

## Hackathon-Specific Tips

1. **Communicate**: Update team on progress daily
2. **Small PRs**: Easier to review, faster to merge
3. **Demo early**: Get feedback from stakeholders
4. **Prioritize**: Focus on MVP first, extras later
5. **Document as you go**: Don't leave it for the end

---

## Checklist Before Final Submission

- [ ] All features working (manual testing)
- [ ] No console errors/warnings
- [ ] API documented
- [ ] README updated with live demo link
- [ ] Code reviewed by at least 1 teammate
- [ ] No hardcoded credentials
- [ ] Database migrations clean
- [ ] Both apps can start without errors

---

Thank you for contributing! 🚀
