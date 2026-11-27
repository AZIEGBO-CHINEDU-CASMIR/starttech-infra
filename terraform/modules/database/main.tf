resource "aws_elasticache_subnet_group" "redis" {
  name        = "${var.redis_name}-subnet-group"
  description = "Private subnet group for StartTech Redis"

  subnet_ids = var.private_subnet_ids

  tags = {
    Name    = "${var.redis_name}-subnet-group"
    Project = "StartTech"
  }
}

resource "aws_security_group" "redis" {
  name        = "${var.redis_name}-sg"
  description = "Allow Redis access only from EKS worker nodes"
  vpc_id      = data.aws_vpc.selected.id

  ingress {
    description     = "Redis access from EKS worker nodes"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [var.eks_worker_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.redis_name}-sg"
    Project = "StartTech"
  }
}

data "aws_vpc" "selected" {
  id = var.vpc_id
}

resource "aws_elasticache_replication_group" "redis" {
  replication_group_id = var.redis_name
  description          = "StartTech application Redis cache"

  engine             = "redis"
  node_type          = "cache.t3.micro"
  num_cache_clusters = 1
  port               = 6379

  subnet_group_name  = aws_elasticache_subnet_group.redis.name
  security_group_ids = [aws_security_group.redis.id]

  automatic_failover_enabled = false
  multi_az_enabled           = false

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  apply_immediately = false

  tags = {
    Name        = var.redis_name
    Environment = var.environment
    Project     = "StartTech"
  }
}