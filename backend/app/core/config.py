from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    PROJECT_NAME: str = "Python React Skeleton"

    # This matches the variable name in your docker-compose.yml
    DATABASE_URL: str = "postgresql+asyncpg://postgres:password@db:5432/app_db"

    model_config = SettingsConfigDict(case_sensitive=True, env_file=".env")


settings = Settings()
