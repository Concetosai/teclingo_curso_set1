import os
from pathlib import Path
from pydantic_settings import BaseSettings

BASE_DIR = Path(__file__).resolve().parent.parent.parent.parent
ENV_FILE = BASE_DIR / ".env"

class Settings(BaseSettings):
    GROQ_API_KEY: str = ""
    GOOGLE_APPS_SCRIPT_URL: str = ""
    GOOGLE_CLIENT_ID: str = ""
    ENVIRONMENT: str = "development"

    class Config:
        env_file = str(ENV_FILE)

settings = Settings()
