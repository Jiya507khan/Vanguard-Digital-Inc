# Vanguard Digital Inc. — Student Information System (RFP Training Build)

**RFP:** DESC/SKR/2026/012 — Hybrid Cloud-Native Application Platform  
**Selected application:** Student Information System (PHP/LAMP)  
**Architecture:** VMware + three-node on-premises K3s for development/staging; AWS EKS for production; ECR, RDS, S3, GitHub Actions, Prometheus/Grafana.

![Vanguard Digital Inc. company logo](app/public/assets/vanguard-digital-logo.png)

**Branding:** The Vanguard Digital Inc. logo is included in the SIS sign-in page, application navigation header, browser favicon, footer, and this README.

> Training implementation. This repository provides a working SIS starter application and infrastructure/deployment templates. AWS infrastructure is not created until Terraform is deliberately applied. Validate all values, costs, versions, and security settings with your team before production use.

## Repository contents
- `app/`: PHP SIS application, database schema, company logo and browser icon
- `docker/`: PHP Apache image
- `compose.yaml`: local development stack
- `kubernetes/onprem/`: K3s staging manifests
- `kubernetes/aws/`: EKS production manifests
- `terraform/aws/`: AWS infrastructure starter (VPC, ECR, EKS, RDS, S3, budget)
- `.github/workflows/`: test, scan, build, sign and deployment workflow
- `monitoring/`: Prometheus and Grafana starter configuration
- `scripts/`: install, backup, restore and rollback helpers
- `docs/`: architecture, migration, security, DR, SOP and RFP compliance

## A. Local Ubuntu installation (safe first milestone)

1. Install Git, Docker Engine/Compose plugin and PHP CLI if desired. For this project, Docker Compose runs the application and MySQL:
   ```bash
   sudo apt update
   sudo apt install -y git curl unzip
   ```
   Install Docker Engine using the official Docker Ubuntu instructions for your Ubuntu release. Then log out/in and verify:
   ```bash
   docker --version
   docker compose version
   git --version
   ```
2. Download/extract this repository, then:
   ```bash
   cd vanguard-digital-sis-rfp
   cp .env.example .env
   ```
3. Edit `.env` and replace every example password/key with unique local values:
   ```bash
   nano .env
   ```
4. Start locally:
   ```bash
   docker compose up -d --build
   docker compose ps
   ```
5. Open `http://localhost:8080`.
6. Initial administrator is created by the database seed only for local training. Login: `admin`; password: `password` (a deliberately weak demo password; change it before sharing or entering any data). Change it before any shared demo. Do not use real student data.
7. View logs:
   ```bash
   docker compose logs -f app
   ```
8. Stop:
   ```bash
   docker compose down
   ```
   Keep data:
   ```bash
   docker compose down
   ```
   Remove local database volume only if you intentionally want to erase it:
   ```bash
   docker compose down -v
   ```

## B. Push to your existing GitHub repository

From the project root:
```bash
git status
git add .
git commit -m "Build SIS and hybrid cloud DevOps foundation"
git branch -M main
git remote -v
```
If no `origin` is listed:
```bash
git remote add origin https://github.com/YOUR-USERNAME/vanguard-digital-sis.git
```
Then:
```bash
git push -u origin main
```
If `origin` already exists, do not add it again. Verify URL with `git remote -v`.

## C. Configure GitHub Actions

In GitHub repository → Settings:
- Actions → General: allow the required GitHub Actions.
- Settings → Environments: create `staging` and `production`; protect production with required reviewers.
- Settings → Secrets and variables → Actions: add only the required values when AWS is ready:
  - `AWS_ROLE_TO_ASSUME`: IAM role ARN for GitHub OIDC (do not use long-lived access keys)
  - `AWS_REGION`
  - `ECR_REPOSITORY`
  - `EKS_CLUSTER_NAME`
  - `EKS_NAMESPACE`
- Configure GitHub branch protection for `main`: require pull request and passing checks.
- Never put `.env`, DB passwords, kubeconfig, AWS keys, or real data in Git.

The workflow in `.github/workflows/ci-cd.yml` runs PHP syntax checks, builds an image, scans it with Trivy, and deploys only when the AWS environment variables/secrets and protected environment are configured. Signing is shown as a dedicated step to enable once the OIDC/signing identity has been configured.

## D. K3s staging on VMware

RFP target is three K3s server nodes. Create three Ubuntu VMs on the ESXi/VMware lab, with stable IPs, synchronized clocks, adequate CPU/RAM/storage and mutually reachable network. A single Ubuntu desktop VM is not a three-node HA cluster.

On each node, set a unique hostname and ensure required K3s ports are reachable only between trusted cluster nodes. On server node 1:
```bash
curl -sfL https://get.k3s.io | sh -s - server --cluster-init
sudo cat /var/lib/rancher/k3s/server/node-token
```
Copy the token securely (do not put it in Git). On server nodes 2 and 3, replace placeholders:
```bash
curl -sfL https://get.k3s.io | K3S_URL=https://SERVER1_IP:6443 K3S_TOKEN='PASTE_TOKEN_SECURELY' sh -s - server
```
On node 1:
```bash
sudo kubectl get nodes -o wide
```
Copy kubeconfig for your user securely and change the server address to a reachable control-plane address. Never commit kubeconfig. Apply staging resources:
```bash
kubectl apply -f kubernetes/onprem/
kubectl -n sis-staging get pods,svc
```
The included on-prem service uses NodePort as a lab baseline. For the RFP production-like on-prem requirement, install/configure MetalLB and an ingress controller with TLS; use `docs/networking.md` and do not expose the dashboard/admin endpoints publicly.

## E. AWS production architecture

The proposal target uses AWS EKS, ECR, RDS and S3. Terraform is a starter blueprint and intentionally requires review and variable customization:
```bash
cd terraform/aws
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars
terraform init
terraform fmt -check
terraform validate
terraform plan
```
Do not run `terraform apply` until you have:
- explicit approval to use the AWS account,
- selected region and realistic budget,
- checked current EKS/RDS/NAT/EBS costs,
- configured MFA and a least-privilege deployment role,
- reviewed networking and public access,
- enabled billing alerts and a budget.

After approval:
```bash
terraform apply
```
This can create billable AWS resources. EKS control plane, EC2 nodes, NAT gateways, RDS and storage may incur ongoing charges. Destroy only after confirming no required data remains:
```bash
terraform destroy
```

## F. RFP acceptance evidence
Use `docs/rfp-compliance.md` to record evidence. Do not mark any requirement complete until you can show the running resource, test result, screenshot/log, and reviewer sign-off. The RFP acceptance test requires a pipeline release to on-prem K3s and AWS, a restore into staging, and an IAM/RBAC/alerting walkthrough.

## G. Security and limitations
This is an educational baseline, not a production-ready student records system. Before real use add formal role-based authorization, password reset/change workflow, audit logs, rate limiting, secure session policy, HTTPS, privacy/legal review, data retention rules, encrypted backups, tested restores, dependency patching and independent security testing. Use synthetic data only in the training environment.
