variable "vpc_id" {}
variable "subnet_ids" { type = list(string) }
variable "db_username" {}
variable "db_password" {sensitive = true}
variable "db_name" {}
variable "sg_ids" { type = list(string) }
variable "multi_az" { default = false }
variable "instance_class" { default = "db.t3.micro" }

variable "allocated_storage" { default = 20}
variable "storage_type" { default = "gp2"}
variable "engine" { default = "mysql"}
variable "engine_version" { default = "8.4.10"}
variable "skip_final_snapshot" { default = true}
variable "publicly_accessible" { default = false}
variable "backup_retention_period" {  default = 0}
variable "deletion_protection" { default = false}
variable "subnet_group_name" { default = "db-subnet-group"}