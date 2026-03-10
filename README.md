# Resume Analyzer

An AI-powered resume analysis tool that provides instant feedback and suggestions for improvement. Built with React (frontend) and Flask (backend), leveraging OpenAI's GPT models for intelligent analysis.

## 🌟 Features

- **PDF & DOCX Support**: Upload resumes in PDF or DOCX format
- **AI-Powered Analysis**: Get comprehensive feedback using OpenAI GPT
- **Job Matching**: Optional job description matching for targeted feedback
- **ATS Optimization**: Receive ATS compatibility scores and suggestions
- **Clean UI**: Modern, responsive interface with drag-and-drop upload
- **Modular Design**: Easy to integrate into other projects

## 🏗️ Architecture

```
resume_analyzer/
├── backend/              # Flask API
│   ├── app.py           # Main Flask application
│   ├── config.py        # Environment-based configuration
│   ├── services/        # Core business logic
│   │   └── analyzer.py  # Resume analysis service
│   ├── uploads/         # Temporary file storage
│   └── requirements.txt # Python dependencies
│
├── frontend/            # React application
│   ├── public/
│   ├── src/
│   │   ├── App.js      # Main application component
│   │   ├── App.css     # Styling
│   │   └── components/ # React components
│   └── package.json    # Node dependencies
│
└── README.md
```

## 🚀 Getting Started

### Prerequisites

- Python 3.8+
- Node.js 14+
- OpenAI API Key

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Create a virtual environment:
```bash
python -m venv venv
venv\Scripts\activate  # Windows
# source venv/bin/activate  # macOS/Linux
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Create a `.env` file from the example:
```bash
copy .env.example .env  # Windows
# cp .env.example .env  # macOS/Linux
```

5. Add your OpenAI API key to `.env`:
```
OPENAI_API_KEY=your-api-key-here
```

6. Run the backend server:
```bash
python app.py
```

The backend will start on `http://localhost:5000`

### Frontend Setup

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm start
```

The frontend will start on `http://localhost:3000`

## 📡 API Endpoints

### Health Check
```
GET /api/health
```

### Upload and Extract Text
```
POST /api/upload
Content-Type: multipart/form-data
Body: { file: <resume file> }
```

### Analyze Resume
```
POST /api/analyze
Content-Type: application/json
Body: {
  "resume_text": "...",
  "job_description": "..." (optional)
}
```

### Full Analysis (Upload + Analyze)
```
POST /api/full-analysis
Content-Type: multipart/form-data
Body: {
  file: <resume file>,
  job_description: "..." (optional)
}
```

### Quick Parse
```
POST /api/parse
Content-Type: application/json
Body: { "resume_text": "..." }
```

## 🔧 Configuration

### Backend Configuration (`.env`)

| Variable | Description | Default |
|----------|-------------|---------|
| `FLASK_ENV` | Environment mode | `development` |
| `PORT` | Backend port | `5000` |
| `HOST` | Backend host | `0.0.0.0` |
| `OPENAI_API_KEY` | OpenAI API key | Required |
| `LLM_MODEL` | OpenAI model to use | `gpt-3.5-turbo` |
| `UPLOAD_FOLDER` | Upload directory | `uploads` |
| `CORS_ORIGINS` | Allowed CORS origins | `http://localhost:3000` |

### Frontend Configuration

Set `REACT_APP_API_URL` in `.env` to change the API endpoint:
```
REACT_APP_API_URL=http://localhost:5000/api
```

## 🎯 Analysis Features

The analyzer provides:

1. **Overall Score** (0-100)
2. **Key Strengths** identified in the resume
3. **Areas for Improvement** with specific suggestions
4. **Skills Identified** from the resume
5. **Experience Level** assessment
6. **Enhancement Suggestions** - actionable items
7. **ATS Compatibility Score** (0-100)
8. **Job Match Score** (when job description provided)
9. **Missing Keywords/Skills** for target job
10. **Job-Specific Recommendations**

## 🔌 Integration Guide

This project is designed to be easily integrated into larger systems:

### As a Microservice
Keep the backend running independently and call its API from your main project.

### As a Module
Import the `ResumeAnalyzer` class directly:
```python
from services.analyzer import ResumeAnalyzer

analyzer = ResumeAnalyzer(api_key="your-key")
result = analyzer.analyze_resume(resume_text, job_description)
```

### Configuration for Integration
- Use environment variables for all configuration
- Customize `UPLOAD_FOLDER` to avoid conflicts
- Adjust CORS settings for your domain
- Consider adding authentication if needed

## 🚢 Deployment

### Backend Deployment
- Ensure `FLASK_ENV=production` in `.env`
- Use a production WSGI server (gunicorn, waitress)
- Set strong `SECRET_KEY`
- Configure appropriate CORS origins

### Frontend Deployment
```bash
cd frontend
npm run build
```
Serve the `build` folder with any static hosting service.

## 🛡️ Security Considerations

- Never commit `.env` file with actual API keys
- Uploaded files are automatically deleted after processing
- Set appropriate CORS origins in production
- Implement rate limiting for production use
- Add authentication for user-specific features

## 📝 Future Enhancements

- [ ] MongoDB integration for saving analysis history
- [ ] User authentication and profiles
- [ ] Resume comparison feature
- [ ] Multiple resume version tracking
- [ ] Export analysis as PDF
- [ ] Support for more file formats
- [ ] Batch processing for multiple resumes

## 🤝 Contributing

This is a personal project for resume showcase. Feel free to fork and customize for your needs.

## 📄 License

MIT License - feel free to use this project for your own portfolio!

## 💡 Interview Talking Points

When discussing this project in interviews:

1. **Architecture Decision**: Explain why React + Flask (component-based UI + Python's excellent libraries for PDF/LLM)
2. **Modularity**: Emphasize the clean separation of concerns and easy integration capability
3. **API Design**: RESTful endpoints with proper error handling
4. **Configuration Management**: Environment-based config for different deployment scenarios
5. **Scalability**: Can be extended with database, authentication, and more features
6. **Error Handling**: Proper error propagation from backend to frontend
7. **User Experience**: File validation, drag-and-drop, loading states

## 📧 Contact

Built by [Your Name] - [Your Email]

---

**Note**: Make sure to add your OpenAI API key in the backend `.env` file before running the application.
