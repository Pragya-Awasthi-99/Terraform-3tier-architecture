variable "vpc_id" {}
variable "subnets" { type = list(string) }
variable "alb_subnets" { type = list(string) }
variable "instance_type" {}
variable "ami_id" {}
variable "desired_capacity" {}
variable "min_size" {}
variable "max_size" {}
variable "sg_ids" { type = list(string) }
variable "alb_sg_id" {}
variable "user_data" { default = "#!/bin/bash\nyum install -y httpd\nsystemctl start httpd\n" }
variable "name_prefix" { default = "web-" }
variable "template_version" { default = "$Latest" }
variable "tag_key" { default = "Name" }
variable "tag_value" { default = "web" }
variable "load_balancer_internal" { default = false }
variable "load_balancer_type" { default = "application" }
variable "web_port" { default = 80 }
variable "web_protocol" { default = "HTTP" }
variable "health_check_path" { default = "/" }