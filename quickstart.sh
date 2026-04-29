#!/bin/bash
# Quick Start Script for Nammavasati
# Run this from the project root directory

echo "🚀 Nammavasati - Quick Start Setup"
echo "===================================="
echo ""

# Check prerequisites
echo "📋 Checking prerequisites..."
command -v python3 >/dev/null 2>&1 || { echo "❌ Python 3 not found. Please install Python 3.9+"; exit 1; }
command -v node >/dev/null 2>&1 || { echo "❌ Node.js not found. Please install Node 16+"; exit 1; }
command -v psql >/dev/null 2>&1 || { echo "⚠️  PostgreSQL not found. You'll need to set up the database manually."; }
echo "✅ Prerequisites check complete"
echo ""

# Setup Backend
echo "📦 Setting up Backend..."
cd backend

# Create virtual environment
echo "Creating virtual environment..."
python3 -m venv venv
source venv/bin/activate  # For Windows: venv\Scripts\activate

# Install dependencies
echo "Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

# Copy .env file
if [ ! -f .env ]; then
    echo "Creating .env file..."
    cp .env.example .env
    echo "⚠️  Please update .env with your database credentials"
fi

echo "✅ Backend setup complete"
echo ""

# Setup Frontend
echo "📦 Setting up Frontend..."
cd ../frontend

# Install dependencies
echo "Installing Node dependencies..."
npm install

# Copy .env file
if [ ! -f .env.local ]; then
    echo "Creating .env.local file..."
    cp .env.example .env.local
fi

echo "✅ Frontend setup complete"
echo ""

# Return to root
cd ..

echo "🎉 Setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Update backend/.env with your PostgreSQL credentials"
echo "2. Create PostgreSQL database: createdb nammavasati"
echo "3. Run migrations: cd backend && python manage.py migrate"
echo "4. Create superuser: python manage.py createsuperuser"
echo "5. Start backend: python manage.py runserver"
echo "6. In another terminal, start frontend: cd frontend && npm start"
echo ""
echo "📖 For detailed setup, see docs/SETUP.md"
echo "🔗 Frontend: http://localhost:3000"
echo "🔗 Backend API: http://localhost:8000/api"
echo "🔗 Admin Panel: http://localhost:8000/admin"
