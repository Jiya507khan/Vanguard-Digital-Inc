output "ecr_repository_url" { value = aws_ecr_repository.sis.repository_url }
output "eks_cluster_name" { value = module.eks.cluster_name }
output "rds_endpoint" { value = aws_db_instance.sis.address }
output "backup_bucket" { value = aws_s3_bucket.backups.bucket }
