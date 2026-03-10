@echo off
echo Starting Resume Analyzer Backend...
echo.

cd backend

if not exist venv (
    echo Creating virtual environment...
    python -m venv venv
)

echo Activating virtual environment...
call venv\Scripts\activate

if not exist .env (
    echo Creating .env file from example...
    copy .env.example .env
    echo.
    echo ⚠️  IMPORTANT: Please add your OPENAI_API_KEY in backend\.env file
    echo.
    pause
)

echo Installing dependencies...
pip install -r requirements.txt

echo.
echo Starting Flask server...
python app.py
