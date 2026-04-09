# Use official Python image
FROM python:3.12-slim

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set working directory
WORKDIR /app

# Copy dependency files first for caching
COPY pyproject.toml uv.lock ./

# Install dependencies (skipping the bytecode compilation)
RUN uv sync --frozen --no-install-project

# Copy entire project
COPY . .

# Expose port
EXPOSE 5000

# Run Uvicorn FastAPI app
CMD ["uv", "run", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "5000"]
