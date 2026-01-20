FROM python:3.12-slim-bookworm

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 1. Create a non-root user with a home directory (-m)
RUN groupadd -g 1000 pythonuser && \
    useradd -m -u 1000 -g pythonuser pythonuser

WORKDIR /app

# 2. Pre-create the cache directory and set ownership
RUN mkdir -p /home/pythonuser/.cache/uv && \
    chown -R pythonuser:pythonuser /home/pythonuser/.cache

# 3. Switch to the non-root user
USER pythonuser

# 4. Set environment variables for UV
ENV UV_CACHE_DIR="/home/pythonuser/.cache/uv"
ENV PATH="/app/.venv/bin:$PATH"
ENV PYTHONUNBUFFERED=1

# 5. Install dependencies
COPY --chown=pythonuser:pythonuser pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev

# 6. Copy application code
COPY --chown=pythonuser:pythonuser . .

CMD ["uv", "run", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
