
# Frontend App - Obelion Assessment

This repository contains the frontend application setup using **Uptime Kuma** (Node.js) for the Obelion Cloud Automation Assessment.

## **Repository Overview**
- Forked from [Uptime Kuma](https://github.com/louislam/uptime-kuma)
- Uses **Docker Compose** to deploy the frontend service.
- GitHub Actions workflow triggers on push to `main` branch:
  1. Build step (`echo "Building frontend..."`)
  2. Deploy to Ubuntu server via SSH (`docker-compose pull && docker-compose up -d`)

## **Files**
- `docker-compose.yml` → Defines the frontend container
- `.github/workflows/frontend.yml` → CI/CD workflow

## **Setup**
1. Fork repo and clone locally
2. Add GitHub Secrets:
   - `FRONTEND_IP` → Public IP of frontend VM
   - `SSH_KEY` → Private SSH key to access VM
3. Push to `main` branch → triggers deployment automatically

## **Notes**
- Docker container runs on port **3001**.
- Do not modify the cloned Uptime Kuma code; workflows handle deployment.
# Obelion-Assessment
