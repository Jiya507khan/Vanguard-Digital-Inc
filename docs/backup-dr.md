# D11 — Backup and disaster recovery

## Objectives from the RFP
- Recovery Point Objective (RPO): no more than 24 hours.
- Recovery Time Objective (RTO): target no more than 4 hours.
- Nightly backups and quarterly restore drills.

## Procedure
1. RDS automated backups and point-in-time recovery are enabled in the production design.
2. Export an additional encrypted logical backup nightly to a versioned S3 bucket; restrict access and enable lifecycle retention.
3. Record UTC timestamp, source, checksum, encryption status and job result.
4. Quarterly, restore a selected backup into an isolated staging database.
5. Validate table counts, sample records, application login, student/course listing and results.
6. Record actual restore duration and data recovery point; compare with RPO/RTO.
7. File evidence and corrective actions. Never test restore over production.
