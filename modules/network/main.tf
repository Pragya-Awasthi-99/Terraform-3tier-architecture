resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
}

resource "aws_subnet" "public" {
  count                   = length(var.public_subnets)
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnets[count.index]
  availability_zone       = var.azs[count.index]
  map_public_ip_on_launch = true
}

resource "aws_subnet" "private" {
  count             = length(var.private_subnets)
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_subnets[count.index]
  availability_zone = var.azs[count.index]
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
}

resource "aws_security_group" "web" {
  vpc_id = aws_vpc.this.id
  ingress {
    from_port   = var.web_port
    to_port     = var.web_port
    protocol    = var.tcp_protocol
    cidr_blocks = [var.open_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.all_protocol
    cidr_blocks = [var.open_cidr]
  }

  tags = {
    Name = var.web_sg_name
  }
}

resource "aws_security_group" "web_alb" {
  vpc_id = aws_vpc.this.id
  ingress {
    from_port   = var.web_port
    to_port     = var.web_port
    protocol    = var.tcp_protocol
    cidr_blocks = [var.open_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.all_protocol
    cidr_blocks = [var.open_cidr]
  }

  tags = {
    Name = var.web_alb_sg_name
  }
}

resource "aws_security_group" "app" {
  vpc_id = aws_vpc.this.id
  ingress {
    from_port       = var.app_port
    to_port         = var.app_port
    protocol        = var.tcp_protocol
    security_groups = [aws_security_group.web.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.all_protocol
    cidr_blocks = [var.open_cidr]
  }

  tags = {
    Name = var.app_sg_name
  }

}

resource "aws_security_group" "db" {
  vpc_id = aws_vpc.this.id
  ingress {
    from_port       = var.db_port
    to_port         = var.db_port
    protocol        = var.tcp_protocol
    security_groups = [aws_security_group.app.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.all_protocol
    cidr_blocks = [var.open_cidr]
  }

  tags = {
    Name = var.db_sg_name
  }
}

output "vpc_id"             { value = aws_vpc.this.id }
output "public_subnets"     { value = aws_subnet.public[*].id }
output "private_subnets"    { value = aws_subnet.private[*].id }
output "web_sg_id"          { value = aws_security_group.web.id }
output "web_alb_sg_id"      { value = aws_security_group.web_alb.id }
output "app_sg_id"          { value = aws_security_group.app.id }
output "db_sg_id"           { value = aws_security_group.db.id }
output "private_db_subnets" { value = aws_subnet.private[*].id }