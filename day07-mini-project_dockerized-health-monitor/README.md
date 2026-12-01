# Dockerized Health Monitor

## Project Overview

A simple Python health monitoring application
deployed using Docker and Docker Compose.

## Technologies

- Linux
- Python
- Docker
- Docker Compose
- Bash

## Endpoints

- / : Application status
- /health : Health check

## Deployment

Build:

docker compose build

Start:

docker compose up -d

Check:

docker compose ps

Logs:

docker compose logs web

Stop:

docker compose down

## Local URL

http://localhost:5000

## Learning Outcomes

- Dockerfile creation
- Docker image building
- Container deployment
- Port mapping
- Health checks
- Docker Compose
- Container troubleshooting
