# /app/main.py
import uvicorn
from fastapi import FastAPI
from config import settings
import logging

# Failure: In Pydantic v2, BaseSettings must be imported from pydantic-settings
# But pydantic-settings is not in requirements.txt
from pydantic import BaseSettings

app = FastAPI(title="Inventory Sync Service")

@app.get("/health")
async def health_check():
    # Failure: The application checks for DB_READY, which is initialized to False
    # and never set to True in the broken configuration.
    if not settings.DB_READY:
        return {"status": "unhealthy", "reason": "database not initialized"}
    return {"status": "healthy"}

if __name__ == "__main__":
    # Failure: Binding to 127.0.0.1 inside a Docker container makes it 
    # unreachable from the host machine or other containers.
    uvicorn.run(app, host="127.0.0.1", port=settings.PORT)
