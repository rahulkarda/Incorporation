# Intro to ArgoCD

## GitOps
Git is single source of truth for all changes (source code, kubernetes manifests, infrastructure as code)

## DVAO Principle
Declarative
Version Controlled
Automated
Observability

## GitOps vs Traditional CI/CD
Feature	Traditional         CI/CD (Jenkins, GitLab CI)	                            GitOps (ArgoCD, FluxCD)
Pipeline Direction	        CI/CD pipelines push changes into cluster (push)	    Cluster pulls changes from Git (pull)
Source of Truth	            CI/CD pipeline definitions	                            Git repo (manifests, Helm charts, Kustomize, etc.)
Security Model	            CI/CD needs cluster credentials (risk of leakage)	    GitOps tools run in-cluster, no external creds needed
Rollback	                Re-run pipeline with old commit (manual)	            Checkout old Git commit → cluster auto-rolls back
Drift Detection	            Manual, often missed	                                Continuous monitoring, auto-healing
Auditability	            Logs in CI/CD server	                                Git history (clear, versioned, signed if needed)

## Drift Detection
If someone manually changes cluster:
Jenkins → doesn’t know
ArgoCD → detects & fixes

