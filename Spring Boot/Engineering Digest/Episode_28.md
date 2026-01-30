# Master SonarQube, SonarLint, and SonarCloud

## What is Sonar?
Sonar tools help improve code quality and security by performing static code analysis

They detect:
Bugs 
Code smells 
Security vulnerabilities
Maintainability issues
Code coverage & duplications

## SonarQube
SonarQube is a self-hosted static code analysis platform used to inspect code quality continuously.

Key Features:
Detects bugs, vulnerabilities, code smells
Supports multiple languages
Integrates with CI/CD pipelines
Enforces Quality Gates
Tracks technical debt

### How it works:
Code → Sonar Scanner → SonarQube Server → Dashboard

To run:
mvn sonar:sonar

Used by:
Teams
Enterprises
On-prem or private cloud setups

Best for:
Centralized quality control
Large teams
Compliance-heavy environments

## SonarLint
SonarLint is an IDE plugin that provides real-time feedback while writing code

Key Features:
Works inside IDEs (IntelliJ, VS Code, Eclipse)
Highlights issues as you type
No server required
Can connect to SonarQube/SonarCloud for consistent rules

Best for:
Developers
Early bug detection
Shifting quality checks left

Think of it as:
Spell-check for your code

## SonarCloud
SonarCloud is a cloud-hosted version of SonarQube, managed by SonarSource

Key Features:
No installation or maintenance
Integrates with GitHub, GitLab, Bitbucket
Automatic PR analysis
Cloud scalability

Best for:
SaaS projects
Open-source projects
Teams using cloud-based CI/CD

## Key Concepts 

### Static Code Analysis:
Analyzing code without executing it
Finds issues early in development

### Quality Gate
A set of conditions that code must pass before being merged/released

Common conditions:
Code coverage ≥ 80%
No new critical bugs
No security vulnerabilities

### Code Smells
Poor coding practices
Don’t break code immediately
Increase technical debt

### Technical Debt
The cost of fixing code quality issues later instead of now

### Bugs vs Vulnerabilities
Bug → causes incorrect behavior
Vulnerability → security risk