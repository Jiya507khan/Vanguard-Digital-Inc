# D2 — K3s node lifecycle

- Provision Ubuntu VMs with supported OS, unique hostnames, fixed IPs, NTP, patch baseline and capacity.
- Join three server nodes using the K3s server URL and secure node token. Protect token and kubeconfig.
- Verify all nodes Ready and datastore healthy before deploying workloads.
- Drain a node before maintenance: `kubectl drain NODE --ignore-daemonsets --delete-emptydir-data`.
- Patch/reboot one node at a time; verify cluster health between nodes.
- Return node: `kubectl uncordon NODE`; validate workloads and storage.
- For replacement, follow K3s supported node removal procedure; never delete datastore files manually.
