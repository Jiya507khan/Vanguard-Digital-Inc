# D9 — Monitoring and alerting

Deploy Prometheus, Grafana, kube-state-metrics and node-exporter using a maintained Helm chart/version after checking compatibility. Collect:
- Node CPU, memory, disk and network
- Pod restarts, readiness, resource use and deployment availability
- Ingress request rate, latency and 5xx errors
- Application health endpoint `/health.php`
- RDS CPU, connections, storage and backup status through CloudWatch

Create operational dashboard (node/pod/app health) and executive dashboard (availability, incidents, capacity, monthly AWS spend). Route alerts to email and SNS. Configure NTP on nodes. The 99% availability target must be measured over a defined monthly window; do not claim it until there is evidence.
