# D7 — Database migration and cutover runbook

1. Inventory the current SIS schema, database version, table sizes, charset, collation, extensions and integrations.
2. Take a verified source backup; record checksum and row counts.
3. Rehearse import into a non-production RDS instance; compare table counts and sample records.
4. Freeze writes during the approved cutover window; take final backup.
5. Restore to RDS using an approved secure transfer path; do not put dumps in Git.
6. Update Kubernetes Secret reference using an external secret mechanism or securely created Secret; never commit plaintext values.
7. Run smoke tests, compare row counts and obtain application-owner approval.
8. Switch DNS only after health checks; keep old service available read-only for the agreed rollback window.
9. If validation fails, revert DNS and restore writes to the old system; record incident and evidence.
