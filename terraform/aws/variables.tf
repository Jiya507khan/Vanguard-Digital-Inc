variable "aws_region" {
  type = string
  default = "ap-southeast-1"
}
variable "project" {
  type = string
  default = "vanguard-sis"
}
variable "vpc_cidr" {
  type = string
  default = "10.40.0.0/16"
}
variable "db_name" {
  type = string
  default = "vanguardsis"
}
variable "db_username" {
  type = string
  default = "sisadmin"
}
variable "db_password" {
  type = string
  sensitive = true
}
variable "alert_email" {
  type = string
}
variable "monthly_budget_usd" {
  type = number
  default = 100
}
