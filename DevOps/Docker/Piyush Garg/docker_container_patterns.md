# Docker Container Patterns - Master Deployments

1. Single Responsibility Container
One container = one process
Easy scaling
Easy debugging

Not “one container for all services”

2. Sidecar Pattern
Helper container attached to main app
Example:
App container
Logging / proxy / config sidecar
Used in Kubernetes heavily

3. Adapter Pattern 
Converts external service interface into app-friendly format
Example:
Your app expects JSON, but an external service returns XML
Use an Adapter container/service that converts XML → JSON

4. Ambassador Pattern
Ambassador container acts as a proxy between your app and external services
Handling communication, retries, or protocol translation
Example:
App → Ambassador → External DB
Improves security & abstraction

5. Work Queue Pattern 
Producer pushes tasks → queue → multiple worker containers process asynchronously
Use: Background jobs (emails, videos, reports)

6. Init Container Pattern
Init containers run before the main container to perform setup tasks
They always complete first, then the main app starts
Example:
DB migration, config preload, fetch secrets

7. Immutable Container Pattern
Never update container — rebuild & redeploy

8. Blue-Green Deployment
Two environments:
Blue (current)
Green (new)
Switch traffic instantly

9. Canary Deployment
Gradually roll out to small % of users

10. Rolling Update
Update containers gradually without downtime

11. Stateless Container Pattern
No local data → use volumes / DB