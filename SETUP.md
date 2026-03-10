# Quick Setup Guide

## First Time Setup

### 1. Backend Setup

1. Open a terminal in the `backend` folder
2. Create virtual environment:
   ```bash
   python -m venv venv
   ```

3. Activate virtual environment:
   ```bash
   venv\Scripts\activate
   ```

4. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

5. Create `.env` file:
   ```bash
   copy .env.example .env
   ```

6. **IMPORTANT**: Edit `backend\.env` and add your OpenAI API key:
   ```
   OPENAI_API_KEY=sk-your-actual-api-key-here
   ```

7. Start the backend:
   ```bash
   python app.py
   ```

### 2. Frontend Setup

1. Open a new terminal in the `frontend` folder
2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the frontend:
   ```bash
   npm start
   ```

The app should open automatically at `http://localhost:3000`

## Running After Setup

### Option 1: Use the batch scripts (Windows)
- Double-click `start-backend.bat` to start the backend
- Double-click `start-frontend.bat` to start the frontend

### Option 2: Manual start
- Terminal 1: `cd backend && venv\Scripts\activate && python app.py`
- Terminal 2: `cd frontend && npm start`

## Troubleshooting

### Backend won't start
- Make sure Python 3.8+ is installed
- Check if port 5000 is available
- Verify OpenAI API key is set in `.env`

### Frontend won't start
- Make sure Node.js 14+ is installed
- Try deleting `node_modules` and running `npm install` again
- Check if port 3000 is available

### Analysis fails
- Verify OpenAI API key is valid
- Check your OpenAI account has credits
- Look at backend terminal for error messages

## Getting OpenAI API Key

1. Go to https://platform.openai.com/
2. Sign up or log in
3. Go to API Keys section
4. Create a new secret key
5. Copy and paste it in `backend\.env`

## Testing the Application

1. Start both backend and frontend
2. Open http://localhost:3000
3. Upload a sample resume (PDF or DOCX)
4. Optionally paste a job description
5. Click "Analyze Resume"
6. View the AI-generated feedback

## Next Steps

- Add your OpenAI API key
- Test with your own resume
- Customize the analysis prompts in `backend/services/analyzer.py`
- Modify the UI styling in `frontend/src/App.css`
- Add MongoDB integration when ready for the main project
