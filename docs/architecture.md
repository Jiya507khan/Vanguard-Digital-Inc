# D1 — Target-state architecture

## Logical architecture
- Developer workstations and GitHub: source, pull requests, protected main branch, tags.
- GitHub Actions: syntax/test → Docker build → Trivy scan → ECR push → Cosign sign → deploy.
- On-premises VMware: three Ubuntu K3s server nodes for development/staging; MetalLB provides a lab LoadBalancer IP; ingress terminates TLS.
- AWS production: VPC private subnets, EKS managed node group, ECR immutable image repository, private RDS MySQL, S3 versioned/encrypted backup bucket, SNS and Budgets.
- Observability: Prometheus/Grafana, cluster metrics, application health, logs and email/SNS alerts.

## Network boundaries
On-premises K3s is isolated to the lab network. AWS workloads run in private subnets. Public entry should be through an approved AWS load balancer and TLS. RDS is private and accepts database traffic only from the EKS node/workload security boundary. Do not expose MySQL, Kubernetes API, Grafana or admin pages to the public internet.

## Design caveat
Three K3s server nodes require three suitable VMs/hosts, stable addressing, time sync and adequate resources. A single VMware guest cannot satisfy the HA acceptance criterion. AWS EKS and associated services are billable.
