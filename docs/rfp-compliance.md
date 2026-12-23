# RFP compliance and evidence register

| Requirement | Repository implementation / evidence still required |
|---|---|
| T1 | K3s three-server staging and EKS production; capture `kubectl get nodes` evidence |
| T2 | GitHub Actions, PR branch protection, release tags, rollback runbook |
| T3 | ECR immutable tags, Trivy scan and Cosign signature verification |
| T4 | ConfigMaps, externally managed Secrets, service accounts and security contexts |
| T5 | TLS ingress, MetalLB on-prem, AWS load balancer, NAT/bridged network diagram |
| T6 | PV/PVC/StorageClass, EBS/EFS design, S3 backup and RDS restore evidence |
| T7 | IAM least privilege/MFA, budget notifications at 50/80/100% |
| T8 | ResourceQuota, LimitRange and documented affinity/anti-affinity/taints plan |
| T9 | Metrics, logs, dashboards, email/SNS alert test, NTP and availability report |
| T10 | Nightly backup, RPO/RTO evidence, quarterly restore drill and as-built docs |

## Deliverable mapping
D1 architecture; D2 K3s; D3 AWS landing zone; D4 ECR scanning/signing; D5 CI/CD; D6 containers/manifests; D7 RDS migration; D8 storage; D9 monitoring; D10 resource policy; D11 DR; D12 training/SOPs.

**Status rule:** mark an item complete only after implementation, test, evidence and reviewer acceptance. Files in this repository are templates and do not prove a cloud resource has been deployed.
