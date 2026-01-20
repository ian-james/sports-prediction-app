from fastapi import FastAPI, Depends
from fastapi.middleware.cors import CORSMiddleware

# --- MISSING IMPORTS START ---
from sqlalchemy import text
from sqlalchemy.ext.asyncio import AsyncSession
from app.db.session import get_db

# --- MISSING IMPORTS END ---
from app.core.config import settings

app = FastAPI(title=settings.PROJECT_NAME)

# --- CORS Configuration ---
origins = [
    "http://localhost:3000",
    "http://127.0.0.1:3000",
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
async def root():
    return {"status": "Backend is running on port 8000"}


@app.get("/health")
async def health_check(db: AsyncSession = Depends(get_db)):
    try:
        # text("SELECT 1") converts a raw string into a SQL expression
        await db.execute(text("SELECT 1"))
        return {"status": "online", "database": "connected", "environment": "docker"}
    except Exception as e:
        # Logging the error to the Docker console helps with debugging
        print(f"Health check failed: {e}")
        return {"status": "error", "database": "disconnected", "detail": str(e)}
