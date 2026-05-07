# ===========================
# IAM Role for EC2 (SSM + CloudWatch)
# ===========================

resource "aws_iam_role" "this" {
  name = "${var.name}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "ssm" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.this.name
}

resource "aws_iam_role_policy_attachment" "cloudwatch" {
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
  role       = aws_iam_role.this.name
}

resource "aws_iam_instance_profile" "this" {
  name = "${var.name}-ec2-profile"
  role = aws_iam_role.this.name

  tags = var.tags
}

# ===========================
# Security Group
# ===========================

resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  description = "Security group for ${var.name}"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = merge(var.tags, {
    Name = "${var.name}-sg"
  })
}

# ===========================
# EC2 Instance
# ===========================

resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  iam_instance_profile   = aws_iam_instance_profile.this.name
  vpc_security_group_ids = [aws_security_group.this.id]

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = var.root_volume_type
    encrypted   = true
  }

  metadata_options {
    http_tokens   = "required"
    http_endpoint = "enabled"
  }

  tags = merge(var.tags, {
    Name = var.name
  })
}

# ===========================
# Additional EBS Volume (optional)
# ===========================

resource "aws_ebs_volume" "additional" {
  count             = var.enable_additional_disk ? 1 : 0
  availability_zone = aws_instance.this.availability_zone
  size              = var.additional_disk_size
  type              = var.additional_disk_type
  encrypted         = true

  tags = merge(var.tags, {
    Name = "${var.name}-additional-volume"
  })
}

resource "aws_volume_attachment" "additional" {
  count       = var.enable_additional_disk ? 1 : 0
  device_name = var.additional_disk_device_name
  volume_id   = aws_ebs_volume.additional[0].id
  instance_id = aws_instance.this.id
}
