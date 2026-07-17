terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# CKV_AWS_18 / TFSEC: S3 bucket with public access
resource "aws_s3_bucket" "public_data" {
  bucket = "my-public-bucket"

  tags = {
    Name = "public-data"
  }
}

resource "aws_s3_bucket_public_access_block" "public_data" {
  bucket = aws_s3_bucket.public_data.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# CKV_AWS_19 / TFSEC: S3 bucket without encryption
resource "aws_s3_bucket" "unencrypted" {
  bucket = "my-unencrypted-bucket"
}

# CKV_AWS_14 / TFSEC: S3 bucket without logging
resource "aws_s3_bucket" "no_logging" {
  bucket = "my-no-logging-bucket"
}

# CKV_AWS_23 / TFSEC: Security group with open ports
resource "aws_security_group" "wide_open" {
  name        = "wide-open"
  description = "Security group with wide open ports"

  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# CKV_AWS_24 / TFSEC: Security group with SSH open
resource "aws_security_group" "ssh_open" {
  name        = "ssh-open"
  description = "Security group with SSH open to world"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# CKV_AWS_16 / TFSEC: RDS without encryption
resource "aws_db_instance" "default" {
  identifier     = "mydb"
  engine         = "mysql"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  username       = "admin"
  password       = "password123"
}

# CKV_AWS_11 / TFSEC: RDS without logging
resource "aws_db_instance" "no_logging" {
  identifier     = "mydb-nolog"
  engine         = "mysql"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  username       = "admin"
  password       = "password123"
  enabled_cloudwatch_logs_exports = []
}

# CKV_AWS_2 / TFSEC: IAM policy with admin access
resource "aws_iam_policy" "admin" {
  name = "admin-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "*"
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

# CKV_AWS_33 / TFSEC: SQS without encryption
resource "aws_sqs_queue" "unencrypted" {
  name = "my-queue"
}

# CKV_AWS_27 / TFSEC: CloudWatch without encryption
resource "aws_cloudwatch_log_group" "unencrypted" {
  name = "my-log-group"
}

# CKV_AWS_7 / TFSEC: Elasticsearch without encryption
resource "aws_elasticsearch_domain" "unencrypted" {
  domain_name = "my-domain"
}

# CKV_AWS_46 / TFSEC: EC2 instance with IMDSv1
resource "aws_instance" "old" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"

  metadata_options {
    http_tokens = "optional"
  }
}
