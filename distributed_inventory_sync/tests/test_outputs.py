import pytest
import requests
import time
import os
import subprocess

def test_service_is_up():
    """Verify the service responds with 200 OK at /health and returns healthy status"""
    url = "http://localhost:8080/health"
    max_retries = 30
    for i in range(max_retries):
        try:
            response = requests.get(url, timeout=5)
            if response.status_code == 200:
                data = response.json()
                if data == {"status": "healthy"}:
                    return
        except requests.exceptions.ConnectionError:
            pass
        time.sleep(2)
    
    pytest.fail("Service at http://localhost:8080/health is not available or returned incorrect response.")

def test_no_pydantic_v1_import():
    """Check if the code has been updated to use pydantic_settings (v2) and not v1"""
    # Verify main.py uses pydantic_settings
    with open("/app/main.py", "r") as f:
        content = f.read()
        assert "from pydantic_settings import BaseSettings" in content
        assert "from pydantic import BaseSettings" not in content

def test_correct_binding():
    """Verify that the service binds to 0.0.0.0 instead of 127.0.0.1"""
    with open("/app/main.py", "r") as f:
        content = f.read()
        assert "host=\"0.0.0.0\"" in content

def test_start_script_no_mkdir():
    """Verify start.sh doesn't attempt to create files in /app/ (no permission)"""
    with open("/app/start.sh", "r") as f:
        content = f.read()
        assert "mkdir" not in content
        assert "logs" not in content

def test_config_db_ready():
    """Check if DB_READY is set to True in config.py"""
    with open("/app/config.py", "r") as f:
        content = f.read()
        assert "DB_READY: bool = True" in content
