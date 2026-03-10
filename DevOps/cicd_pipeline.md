# CI/CD Pipeline

CI/CD pipeline = automated system that takes code from Git → builds it → tests it → packages it → deploys it automatically

Developer
   │
   ▼
Push code to Git
   │
   ▼
Webhook triggers Jenkins
   │
   ▼
Jenkins pulls code
   │
   ▼
Install dependencies
   │
   ▼
Build application
   │
   ▼
Create artifact
   │
   ▼
Run tests (unit / integration / regression)
   │
   ▼
Code quality checks
   │
   ▼
Build Docker image
   │
   ▼
Deploy to server / Kubernetes
   │
   ▼
Monitoring

| Term                  | Meaning                                     |
| --------------------- | ------------------------------------------- |
| Artifact              | packaged build ready for deployment         |
| Pipeline              | automated workflow of build + test + deploy |
| Webhook               | Git notification that triggers Jenkins      |
| CI                    | automatically build and test code           |
| CD                    | automatically deploy code                   |
| Regression/Diff tests | ensure new code doesn't break old features  |

Full CI/CD Pipeline Flow
1️⃣ Developer writes code and pushes to Git

A developer writes code locally and commits it.

Example:

git add .
git commit -m "Added login feature"
git push origin main

This code goes to a repository on platforms like:

GitHub

GitLab

Bitbucket

Once the push happens, a webhook triggers the CI/CD pipeline.

2️⃣ Jenkins detects the code push

Jenkins is configured to monitor the repository.

When code is pushed:

Git sends a webhook notification

Jenkins pipeline automatically starts

Jenkins now performs the automated steps.

3️⃣ Jenkins pulls the latest code

Jenkins clones the repository.

Example internally:

git clone repo-url

Now Jenkins has the latest version of the code in its workspace.

4️⃣ Dependency Installation

Before building, Jenkins installs dependencies.

Examples:

For Node.js:

npm install

For Java:

mvn install

For Python:

pip install -r requirements.txt

This prepares the environment to build the application.

5️⃣ Build Stage

Now Jenkins builds the application.

Build means converting source code into a runnable package.

Examples:

Language	Build Result
Java	.jar or .war file
Node	compiled bundle
C++	binary executable

Example command:

mvn package
6️⃣ Artifact Creation

The output of the build is called an Artifact.

Artifact

A ready-to-deploy package of the application.

Examples:

app.jar
app.war
docker image
zip package

Artifacts are usually stored in repositories like:

JFrog Artifactory

Nexus Repository Manager

Why store artifacts?

Because the same build is reused in all environments (dev → staging → production).

7️⃣ Run Automated Tests

Jenkins runs different tests automatically.

Unit Tests

Tests individual functions.

Example:

test login function
test payment calculation
Integration Tests

Tests how components interact.

Example:

API + database communication
Diff Tests (Regression tests)

These check if new code broke old functionality.

Example idea:

Old feature worked before
After new commit → run test again
If test fails → pipeline stops

If any test fails:

Pipeline FAILS
Developer gets notification
Deployment stops
8️⃣ Code Quality & Security Checks

Optional but common stage.

Tools analyze code quality.

Example tools:

SonarQube for code quality

Security scanners

Checks include:

code smells

vulnerabilities

duplicated code

bad practices

9️⃣ Containerization (Optional but common)

Application may be packaged into a container using:

Docker

Example:

docker build -t app-image .

This creates a Docker image.

Image may be stored in registries like:

Docker Hub

Amazon ECR

🔟 Deployment Stage (CD)

If all tests pass, Jenkins deploys the application.

Deployment environments usually go in this order:

Development → Staging → Production
Deployment can happen using

SSH

Docker

Kubernetes

Cloud services

Example with:

Kubernetes

Jenkins runs:

kubectl apply -f deployment.yaml

Now the new version is deployed.

1️⃣1️⃣ Monitoring

After deployment, monitoring tools track system health.

Examples:

Prometheus

Grafana

They monitor:

CPU

memory

errors

response time

If something breaks → alerts are sent.
