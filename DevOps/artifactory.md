# Artifactory
1. What is Artifactory

In a CI/CD pipeline:

Dev writes code → Git
CI builds code → generates artifact (JAR, Docker image, etc.)
Artifactory stores artifact
CD deploys artifact

It ensures build once, deploy everywhere

2. What are Artifacts?

Artifacts are build outputs, like:
.jar, .war (Java)
.zip, .tar
Docker images
npm packages
Python wheels (.whl)

3. Repository Types (VERY IMPORTANT)

Artifactory has 3 main repo types:
1. Local Repository
Stores your internal artifacts
Example: your built Spring Boot .jar
2. Remote Repository
Proxy for external repos like:
Maven Central
npm registry
Caches dependencies locally

reduces internet dependency + faster builds

3. Virtual Repository
Combines multiple repos into one URL
Used by developers

cleaner abstraction

4. Supported Package Types

Artifactory supports multiple ecosystems:
Maven / Gradle
npm (Node.js)
Docker
Python (pip)
NuGet (.NET)
Helm charts (Kubernetes)

one tool for all artifacts

5. Integration with CI/CD

Artifactory integrates with:
Jenkins
GitHub Actions
GitLab CI

Typical flow:
Code → Build (CI) → Upload to Artifactory → Deploy

6. Build vs Release Repositories

Best practice:

Snapshot repo → for dev builds (1.0-SNAPSHOT)
Release repo → for stable builds (1.0.0)

ensures version discipline

7. Versioning 

Semantic versioning:
MAJOR.MINOR.PATCH

Example:

1.0.0 → stable
1.1.0 → new feature
1.0.1 → bug fix

Artifactory tracks versions for rollback & traceability

8. Metadata & Build Info

Artifactory stores:
Build number
Dependencies used
Environment variables
Who built it

helps debugging & auditing

9. Access Control (Security)
Role-based access control (RBAC)
Permissions:
Read
Write
Deploy
Delete

ensures secure artifact handling

10. Docker Registry Support

Artifactory can act as a:
Private Docker registry

Flow:
docker build → docker push → Artifactory → deploy via Kubernetes

Works with:
Docker
Kubernetes

11. Caching & Proxying

Remote repos cache dependencies:
first build → slow
next builds → fast (cached)

12. Replication (High Availability)
Sync artifacts across regions
Used in global systems

improves availability + disaster recovery

13. REST API & Automation

Artifactory provides APIs for:
Upload/download artifacts
Manage repos
Trigger builds

used in CI/CD pipelines

🔹 14. Cleanup Policies (Important in real systems)

Artifacts grow fast → need cleanup:
Delete old snapshots
Retain last N versions
Time-based cleanup

saves storage cost

15. Difference: Artifactory vs Nexus
Feature	    Artifactory	    Nexus
Vendor	    JFrog	        Sonatype
Ecosystem	Wider support	Good but slightly less
UI	        Better	        Decent
Enterprise 	Strong	        Moderate
features

16. Where Artifactory fits in DevOps lifecycle
Code → Build → Store (Artifactory) → Deploy → Monitor