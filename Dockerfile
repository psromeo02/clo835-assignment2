# CLO835 Assignment 2 - Python app
# Small official Python image; the build is pinned to linux/amd64
# because the Kubernetes nodes are x86_64.
FROM python:3.13-slim

WORKDIR /app

# The app is one file and uses only the standard library,
# so there is nothing to install and no build step.
COPY apps/python/app.py .

# Print log lines immediately (no output buffering).
ENV PYTHONUNBUFFERED=1

EXPOSE 8080
CMD ["python", "app.py"]
