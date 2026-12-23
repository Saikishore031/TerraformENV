# Security group for EC2 instance Testec3 (us-east-1)
# Fixes rule: ec2-sg-unrestricted-ssh-rdp
# Task: TASK-0a530a6360ae
#
# Previously: sg-0f7c8dc5aa40bc7fe (launch-wizard-10) allowed inbound TCP/22 from 0.0.0.0/0
# Now:        SSH is restricted to var.ssh_allowed_cidr — no world-open access.

resource "aws_security_group" "instance_sg" {
  name        = "ec2-testec3-restricted-ssh"
  description = "Security group for Testec3: SSH restricted to known CIDRs (no 0.0.0.0/0)"

  ingress {
    description = "SSH from allowed CIDRs only — do NOT set to 0.0.0.0/0"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_allowed_cidr
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ec2-testec3-restricted-ssh"
    IaC  = "terraform"
  }
}
