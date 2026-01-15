# Top AWS Services Explained - System Design

## 1. Identity & Access
- IAM (Identity and Access Management) – Manage users, groups, roles, and permissions securely  
- SES (Simple Email Service) – Managed service to send transactional or marketing emails  

## 2. Compute
- EC2 (Elastic Compute Cloud) – Virtual servers for running applications  
- Lambda – Serverless compute, runs code on demand without managing servers  
- Auto Scaling Group – Automatically scale EC2 instances based on load  

## 3. Networking & Traffic Management
- VPC (Virtual Private Cloud) – Isolated private network in AWS  
- Load Balancer (ALB / NLB) – Distribute traffic  
  - ALB → HTTP / Layer 7 routing  
  - NLB → TCP / Layer 4 routing  
- Route 53 – DNS service with traffic routing and health checks  
- CloudFront – CDN for caching and delivering content globally  
- API Gateway – Managed service to create, secure, and monitor APIs  

## 4. Storage & Database
- S3 (Simple Storage Service) – Highly durable object storage  
- ECR (Elastic Container Registry) – Store Docker container images privately  
- RDS (Relational Database Service) – Managed relational database  
- DocumentDB – Managed NoSQL database, MongoDB-compatible  
- ElastiCache – In-memory caching (Redis/Memcached) for fast data access  

## 5. Containers & Orchestration
- ECS (Elastic Container Service) – AWS-managed container orchestration, simpler than Kubernetes  
- EKS (Elastic Kubernetes Service) – Managed Kubernetes service on AWS  

## 6. Messaging & Streaming
- SQS (Simple Queue Service) – Decoupled message queues  
- SNS (Simple Notification Service) – Publish/subscribe notifications  
- Kinesis – Real-time streaming data platform  

## 7. Monitoring & Auditing
- CloudWatch – Metrics, logs, and alarms for observability  
- CloudTrail – Tracks API calls and user activity for auditing  

## 8. Infrastructure as Code
- CloudFormation – Define and deploy infrastructure as code using templates  

## 9. AI / ML Services
- Bedrock – Fully managed foundation model service for building AI applications  
- Bedrock AgentCore – Agent-based orchestration for Bedrock AI models  


