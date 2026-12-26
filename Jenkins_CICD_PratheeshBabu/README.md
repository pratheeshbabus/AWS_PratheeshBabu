# Jenkins CI/CD Automation – Tutedude Assignment

**Student:** Pratheesh Babu  
**Project:** Automated CI/CD Deployment of Flask Backend and Express Frontend  
**GitHub Repository:** https://github.com/pratheeshbabus/AWS_PratheeshBabu  
**Branch:** `master`

---

## 1. Project Overview

This project demonstrates Continuous Integration and Continuous Deployment (CI/CD) using Jenkins for two applications:

- **Flask Backend:** Python-based REST API running on port `5000` inside its container.
- **Express Frontend:** Node.js application running on port `3000`.

Two independent Jenkins pipelines automate deployment of the backend and frontend when changes are detected in the GitHub repository. Docker and Docker Compose are used to build and run the application containers.

## 2. Architecture

The implementation uses the following components:

1. GitHub – source code repository.
2. Jenkins – CI/CD automation server.
3. SSH and SCP – secure deployment connection and file transfer.
4. Docker – application containerization.
5. Docker Compose – application deployment and container management.

### Deployment workflow

```text
             Developer
                 |
                 v
          GitHub Repository
                 |
          SCM Polling (~5 min)
                 |
                 v
              Jenkins
             /       \
            v         v
    Flask Pipeline  Express Pipeline
            |         |
            +----+----+
                 |
              SSH/SCP
                 |
                 v
        Ubuntu Deployment Server
                 |
           Docker Compose
             /       \
            v         v
       Flask API   Express App
       Port 5000   Port 3000
```

## 3. Technologies Used

| Component | Technology |
|---|---|
| Backend | Python, Flask |
| Frontend | Node.js, Express |
| CI/CD | Jenkins |
| Source Control | Git, GitHub |
| Containerization | Docker |
| Container Management | Docker Compose |
| Deployment | SSH and SCP |
| Operating System | Ubuntu 24.04 LTS |
| Jenkins Runtime | Java 21 |

## 4. Source Code Structure

```text
AWS_PratheeshBabu/
├── backend/
│   ├── app.py
│   ├── Dockerfile
│   ├── requirements.txt
│   └── ci/
│       └── Jenkinsfile
│
├── frontend/
│   ├── server.js
│   ├── Dockerfile
│   ├── package.json
│   ├── package-lock.json
│   └── ci/
│       └── Jenkinsfile
│
└── compose.yaml
```

## 5. Jenkins Configuration

Jenkins runs as a Docker container on the Ubuntu deployment server. The SSH Agent plugin is installed, and an SSH deployment credential is configured in Jenkins.

Two independent pipeline jobs were created:

### `flask-backend-cicd`

Pipeline script path: `backend/ci/Jenkinsfile`

1. Checks out the source code from GitHub.
2. Transfers the Flask application files to the Ubuntu server using SCP.
3. Builds the Flask Docker image.
4. Recreates and starts the backend container using Docker Compose.

### `express-frontend-cicd`

Pipeline script path: `frontend/ci/Jenkinsfile`

1. Checks out the source code from GitHub.
2. Transfers the Express application files to the Ubuntu server using SCP.
3. Builds the Express Docker image.
4. Recreates and starts the frontend container using Docker Compose.

Both Jenkins jobs use the public GitHub repository and the `master` branch. The SSH private key is stored in Jenkins credentials under the ID `jenkins-deploy-key`.

## 6. CI/CD Trigger Configuration

SCM polling is enabled in both Jenkins jobs with the following schedule:

```text
H/5 * * * *
```

Jenkins checks the configured GitHub repository approximately every five minutes and triggers a build when it detects a change.

GitHub webhooks were not configured because Jenkins is accessed privately on the deployment network. SCM polling was used instead. Since both jobs monitor the same repository and branch, a repository change may cause both jobs to run.

## 7. Docker Deployment

The application uses Docker Compose to manage both services. The Compose project name is `terraform-part2`.

### Backend

- Framework: Flask
- Internal container port: `5000`
- Image: `aws-flask-backend:v1`

### Frontend

- Framework: Express
- Container port: `3000`
- Published host port: `3000`
- Image: `aws-express-frontend:v1`

The frontend communicates with the backend through the Docker Compose service address:

```text
http://backend:5000
```

The Jenkins pipelines deploy their respective services independently. The deployment command used by the pipelines is equivalent to:

```bash
docker compose -p terraform-part2 -f compose.yaml up -d --build backend
```

for the backend, and:

```bash
docker compose -p terraform-part2 -f compose.yaml up -d --build frontend
```

for the frontend.

## 8. Verification and Testing

The following checks were completed:

- Jenkins SSH connectivity test completed successfully.
- Flask backend pipeline completed successfully.
- Express frontend pipeline completed successfully.
- Docker Compose showed both application containers running.
- Flask backend health endpoint verified from inside the backend container.
- Express frontend health endpoint verified.
- Frontend successfully retrieved backend information.

### Application URLs

Frontend:

```text
http://10.10.4.66:3000
```

Frontend health endpoint:

```text
http://10.10.4.66:3000/health
```

The backend is exposed internally to the Docker Compose network and is not published as a host port in the Compose configuration. Its health endpoint is available to the frontend at `http://backend:5000/health` from within that network.

A successful health check returns:

```json
{
  "status": "healthy"
}
```

## 9. Screenshots

The `screenshots` directory contains evidence of:

1. Jenkins dashboard displaying both pipeline jobs.
2. Successful Flask backend pipeline execution.
3. Successful Express frontend pipeline execution.
4. Docker containers running.
5. Application running with frontend and backend integration.

## 10. Security Considerations

- SSH key-based authentication is used for deployment.
- The private SSH key is stored in Jenkins credentials.
- Deployment credentials are not stored in the GitHub repository.
- Jenkins is accessed through the private network.
- Application containers are managed through Docker Compose.

## 11. Deployment Environment Note

The Jenkins deployment demonstrated in this project uses the existing Ubuntu server `tspl-dev257` on the private network. Jenkins is accessed at `http://10.10.4.66:8080`, and the frontend is accessed at `http://10.10.4.66:3000` from the same reachable network.

This documentation does not claim that this Jenkins deployment host is an AWS EC2 instance. If the assignment specifically requires deployment to an AWS EC2 instance, that requirement should be confirmed separately before submission.

## 12. Conclusion

This project demonstrates a CI/CD workflow using Jenkins, GitHub, Docker, Docker Compose, and SSH. Separate Jenkins pipelines were implemented for the Flask backend and Express frontend. Both pipelines successfully retrieve source code, transfer the required application files, build Docker images, and deploy the updated services.

SCM polling provides automated source-change detection without requiring Jenkins to be publicly accessible. The implementation demonstrates automated deployment, containerization, independent service management, and application verification.

---

**End of Project Documentation**
