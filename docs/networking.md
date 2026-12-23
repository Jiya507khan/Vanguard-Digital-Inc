# Networking and ingress runbook

1. Record VMware NAT and bridged network ranges; avoid overlapping AWS VPC CIDRs.
2. Assign stable IPs and DNS names to all three K3s server nodes. Permit required K3s control-plane traffic only among cluster nodes.
3. Install MetalLB using its official documentation and reserve an unused address pool in the lab subnet. Do not copy a guessed pool.
4. Install an ingress controller; use a trusted certificate or an internal CA for staging TLS.
5. AWS: use private EKS nodes and an approved AWS load balancer/ingress controller for application ingress. Keep RDS private.
6. Document DNS TTL and rollback before cutover. Test health checks before switching DNS.
7. Verify NTP/time synchronization on Linux nodes and AWS resources.
