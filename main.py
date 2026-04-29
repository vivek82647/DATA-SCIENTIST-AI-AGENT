from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from routers import upload, eda, ml, insights, chat
import uvicorn

app = FastAPI(
    title="AI Data Analyzer API",
    description="Production-level AI-powered data analysis backend",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(upload.router, prefix="/api", tags=["Upload"])
app.include_router(eda.router, prefix="/api", tags=["EDA"])
app.include_router(ml.router, prefix="/api", tags=["ML"])
app.include_router(insights.router, prefix="/api", tags=["Insights"])
app.include_router(chat.router, prefix="/api", tags=["Chat"])

@app.get("/")
def root():
    return {"status": "AI Data Analyzer API is running 🚀"}

if __name__ == "__main__":
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
