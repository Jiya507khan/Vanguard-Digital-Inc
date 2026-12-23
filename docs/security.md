# Security baseline and handover checklist

- MFA for human AWS identities; no root access keys; least-privilege IAM roles.
- GitHub OIDC federation; no long-lived AWS keys in GitHub secrets.
- Secrets never committed. Use AWS Secrets Manager/External Secrets or a sealed-secret process for cluster credentials.
- Branch protection, PR review, immutable image tags, Trivy scan and Cosign signatures.
- Non-root containers, dropped Linux capabilities, read-only root filesystem, resource requests/limits.
- Kubernetes service accounts with automount disabled unless needed; namespace RBAC, quotas and limit ranges.
- Private RDS, encrypted storage, TLS ingress, security groups with narrow source ranges.
- Patch base images and dependencies; rotate credentials; enable audit logs.
- Use synthetic data only in training. Before real student records, complete privacy review, access roles, audit trails, retention and incident-response approvals.
