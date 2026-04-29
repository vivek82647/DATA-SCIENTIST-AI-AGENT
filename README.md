# 🧠 DataSense AI — Production Data Analyzer

> Upload any CSV → Get instant AI-powered insights, EDA, visualizations & AutoML in seconds.

![Tech Stack](https://img.shields.io/badge/FastAPI-0.111-green) ![Pandas](https://img.shields.io/badge/Pandas-2.2-blue) ![Scikit--learn](https://img.shields.io/badge/Scikit--learn-1.5-orange) ![Plotly](https://img.shields.io/badge/Plotly-5.22-purple)

---

## ✨ Features

| Feature | Description |
|---|---|
| 📂 **File Upload** | Drag-drop CSV upload, large file support |
| 🧹 **Auto Cleaning** | Missing values, duplicates, outliers — auto-handled |
| 📊 **Smart EDA** | Distribution plots, boxplots, heatmaps, scatter plots |
| 💡 **Hinglish Insights** | Human-readable insights in simple Hinglish |
| 🤖 **AutoML** | Auto-detects classification/regression, trains 3 models |
| ⭐ **Feature Importance** | Ranked feature impact on predictions |
| 🎯 **Confusion Matrix** | Visual model evaluation for classification |
| 💬 **Chat with Data** | Ask natural language questions about your dataset |
| 🧒 **ELI5 Mode** | Explain your dataset like you're 10 years old |
| ⬇️ **Export** | Download cleaned CSV directly |

---

## 📁 Project Structure

```
ai-data-analyzer/
├── backend/
│   ├── main.py                  # FastAPI app entry point
│   ├── requirements.txt
│   ├── Dockerfile
│   ├── routers/
│   │   ├── upload.py            # POST /api/upload
│   │   ├── eda.py               # GET  /api/eda/{session_id}
│   │   ├── ml.py                # GET  /api/train/{session_id}
│   │   ├── insights.py          # POST /api/insights/{session_id}
│   │   └── chat.py              # POST /api/chat/{session_id}
│   ├── services/
│   │   ├── cleaner.py           # Data cleaning logic
│   │   ├── eda_service.py       # EDA computations
│   │   ├── ml_service.py        # AutoML training
│   │   └── insights_service.py  # Hinglish insight generation
│   └── utils/
│       └── store.py             # In-memory session store
└── frontend/
    └── index.html               # Full React SPA (zero build-step)
```

---

## 🚀 Quick Start

### Option A — Local (Recommended for Dev)

```bash
# 1. Clone & setup
git clone https://github.com/yourname/datasense-ai.git
cd datasense-ai
bash setup.sh

# 2. Start backend
cd backend
source venv/bin/activate
uvicorn main:app --reload --port 8000

# 3. Start frontend (new terminal)
cd frontend
python3 -m http.server 3000

# 4. Open browser
open http://localhost:3000
```

### Option B — Docker Compose

```bash
docker-compose up --build
# Frontend: http://localhost:3000
# Backend:  http://localhost:8000
# API Docs: http://localhost:8000/docs
```

---

## 🌐 API Reference

### Upload CSV
```http
POST /api/upload
Content-Type: multipart/form-data

file: <your-file.csv>
```
**Response:**
```json
{
  "session_id": "uuid",
  "filename": "data.csv",
  "shape": {"rows": 1000, "cols": 12},
  "columns": ["age", "salary", ...],
  "preview": [...],
  "cleaning_report": { ... }
}
```

### Run EDA
```http
GET /api/eda/{session_id}
```

### Get Histogram
```http
GET /api/eda/{session_id}/histogram?col=age&bins=30
```

### Scatter Plot Data
```http
GET /api/eda/{session_id}/scatter?col_x=age&col_y=salary
```

### Train ML Models
```http
GET /api/train/{session_id}?target_col=salary
```
**Response:**
```json
{
  "problem_type": "regression",
  "best_model": "Random Forest",
  "best_score": 0.923,
  "metric": "r2_score",
  "models": { ... },
  "feature_importance": [...]
}
```

### Get Insights
```http
POST /api/insights/{session_id}
Content-Type: application/json

{"ml_results": { ... }}
```

### Chat with Data
```http
POST /api/chat/{session_id}
Content-Type: application/json

{"question": "Average salary kya hai?"}
```

### Download Cleaned CSV
```http
GET /api/download/{session_id}
```

---

## ☁️ Deployment

### Backend → Railway / Render

```bash
# railway.json (already configured via Dockerfile)
railway up

# or Render: connect GitHub repo, set:
# Build Command: pip install -r requirements.txt
# Start Command: uvicorn main:app --host 0.0.0.0 --port $PORT
```

### Frontend → Vercel / Netlify / GitHub Pages

Since the frontend is a single HTML file:

```bash
# Vercel
vercel deploy frontend/

# Netlify
# Drag & drop the frontend/ folder at netlify.com/drop

# GitHub Pages
# Copy index.html to docs/ and enable Pages in repo settings
```

### Update API URL in frontend
Edit `frontend/index.html` line:
```js
const API = 'https://your-backend.railway.app/api';
```

---

## 🛠 Tech Stack

| Layer | Technology |
|---|---|
| **Frontend** | React 18, Plotly.js, Vanilla CSS |
| **Backend** | FastAPI, Python 3.11 |
| **Data** | Pandas, NumPy |
| **ML** | Scikit-learn (LR, DT, RF) |
| **Charts** | Plotly.js |
| **Container** | Docker, Docker Compose |
| **Session** | In-memory (Redis for prod) |

---

## 🔧 Production Enhancements

For production at scale, consider:

- **Redis** for session storage (replace `utils/store.py`)
- **S3/GCS** for CSV file storage
- **Celery** for async ML training jobs
- **PostgreSQL** to persist analysis results
- **Auth** (JWT) for multi-user support
- **Rate limiting** via `slowapi`

---

## 📊 Supported ML Models

| Problem | Models |
|---|---|
| Classification | Logistic Regression, Decision Tree, Random Forest |
| Regression | Linear Regression, Decision Tree, Random Forest |

Auto-detection logic:
- Float dtype → Regression
- Int with >20 unique and >5% uniqueness ratio → Regression
- Otherwise → Classification

---

## 💡 Sample Questions for Chat

- "Kitne rows hain dataset mein?"
- "Average age kya hai?"
- "Missing values kahan hain?"
- "Salary aur experience mein correlation hai?"
- "Outliers kahan hain?"
- "Unique values kitne hain?"

---

## 📄 License

MIT © 2024 DataSense AI
