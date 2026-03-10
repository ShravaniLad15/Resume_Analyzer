@echo off
echo Starting Resume Analyzer Frontend...
echo.

cd frontend

if not exist node_modules (
    echo Installing dependencies...
    npm install
)

echo.
echo Starting React development server...
npm start
