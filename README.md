# SimpleTimeService

## Overview
SimpleTimeService is a minimal web service that returns the current timestamp
and the IP address of the client in JSON format.

## API Response
GET /

```json
{
  "timestamp": "<current UTC time>",
  "ip": "<client IP address>"
}

Prerequisites
- Docker  
  https://docs.docker.com/get-docker/
- Internet access to pull public Docker images

Internet access to pull public images
Run Locally Using Docker
Pull Image
docker pull hashmi437/simple-time-service:latest

## Run Locally Using Docker

### Pull Image
```bash
docker pull hashmi437/simple-time-service:latest


Run Container
docker run -p 8080:8080 hashmi437/simple-time-service:latest

Test
Open browser: http://localhost:8080

Container Details
Runs as a non-root user
Lightweight image based on python:3.12-slim
Exposes port 8080

Part 2:

## Cloud Deployment (AWS ECS)

This project deploys the application on AWS ECS Fargate using Terraform.

### Prerequisites
- AWS CLI configured
- Terraform installed

### Deploy
```bash
cd terraform
terraform init
terraform apply

Access Application
After apply completes, Terraform outputs the ALB DNS name.
# simpletime-alb-422661893.ap-south-1.elb.amazonaws.com
Open it in a browser to access the service.
