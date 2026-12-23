data "aws_availability_zones" "available" { state = "available" }
module "vpc" {
  source = "terraform-aws-modules/vpc/aws"
  version = "5.21.0"
  name = "${var.project}-vpc"
  cidr = var.vpc_cidr
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
  private_subnets = ["10.40.1.0/24", "10.40.2.0/24"]
  public_subnets = ["10.40.101.0/24", "10.40.102.0/24"]
  enable_nat_gateway = true
  single_nat_gateway = true
  enable_dns_hostnames = true
  tags = { Project = var.project }
}
module "eks" {
  source = "terraform-aws-modules/eks/aws"
  version = "20.31.6"
  cluster_name = "${var.project}-prod"
  cluster_version = "1.31"
  subnet_ids = module.vpc.private_subnets
  vpc_id = module.vpc.vpc_id
  eks_managed_node_groups = {
    general = { instance_types = ["t3.medium"], min_size = 2, max_size = 3, desired_size = 2 }
  }
  tags = { Project = var.project }
}
resource "aws_ecr_repository" "sis" {
  name = var.project
  image_tag_mutability = "IMMUTABLE"
  image_scanning_configuration { scan_on_push = true }
  encryption_configuration { encryption_type = "AES256" }
}
resource "aws_s3_bucket" "backups" { bucket_prefix = "${var.project}-backups-" }
resource "aws_s3_bucket_versioning" "backups" {
  bucket = aws_s3_bucket.backups.id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "backups" {
  bucket = aws_s3_bucket.backups.id
  rule { apply_server_side_encryption_by_default { sse_algorithm = "AES256" } }
}
resource "aws_db_subnet_group" "sis" {
  name = "${var.project}-db-subnets"
  subnet_ids = module.vpc.private_subnets
}
resource "aws_security_group" "rds" {
  name = "${var.project}-rds"
  description = "RDS access only from EKS cluster security group"
  vpc_id = module.vpc.vpc_id
  ingress {
    from_port = 3306
    to_port = 3306
    protocol = "tcp"
    security_groups = [module.eks.node_security_group_id]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_db_instance" "sis" {
  identifier = "${var.project}-mysql"
  engine = "mysql"
  engine_version = "8.0"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  max_allocated_storage = 100
  db_name = var.db_name
  username = var.db_username
  password = var.db_password
  db_subnet_group_name = aws_db_subnet_group.sis.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible = false
  storage_encrypted = true
  backup_retention_period = 7
  skip_final_snapshot = true
  deletion_protection = false
}
resource "aws_sns_topic" "budget" { name = "${var.project}-budget-alerts" }
resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.budget.arn
  protocol = "email"
  endpoint = var.alert_email
}
resource "aws_budgets_budget" "monthly" {
  name = "${var.project}-monthly-budget"
  budget_type = "COST"
  limit_amount = tostring(var.monthly_budget_usd)
  limit_unit = "USD"
  time_unit = "MONTHLY"
  notification {
    comparison_operator = "GREATER_THAN"
    threshold = 50
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_sns_topic_arns = [aws_sns_topic.budget.arn]
  }
  notification {
    comparison_operator = "GREATER_THAN"
    threshold = 80
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_sns_topic_arns = [aws_sns_topic.budget.arn]
  }
  notification {
    comparison_operator = "GREATER_THAN"
    threshold = 100
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_sns_topic_arns = [aws_sns_topic.budget.arn]
  }
}
