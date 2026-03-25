# /app/config.py
import os
from pydantic import BaseSettings

class Settings(BaseSettings):
    # Failure: System provide DATABASE_URL, but code looks for DB_URL
    DB_URL: str = os.getenv("DB_URL", "sqlite:///./test.db")
    PORT: int = int(os.getenv("PORT", 8080))
    # Failure: Initial status is False, health check will fail
    DB_READY: bool = False

    class Config:
        case_sensitive = True

settings = Settings()
