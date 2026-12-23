variable "aws_access_key" {
  description = "AWS access key"
  type        = string
  default     = ""
}

variable "aws_secret_key" {
  description = "AWS secret key"
  type        = string
  default     = ""
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ami" {
  type        = string
  description = "Ubuntu AMI ID"
}

variable "instance_type" {
  type        = string
  description = "Instance type"
}

variable "name_tag" {
  type        = string
  description = "Name of the EC2 instance"
}

variable "ssh_allowed_cidr" {
  description = "List of CIDR blocks allowed SSH (port 22) access to the EC2 instance. Must NOT include 0.0.0.0/0 or ::/0. Restrict to known IP ranges (VPN, bastion, office)."
  type        = list(string)
  default     = []
  validation {
    condition     = !contains(var.ssh_allowed_cidr, "0.0.0.0/0") && !contains(var.ssh_allowed_cidr, "::/0")
    error_message = "ssh_allowed_cidr must not include 0.0.0.0/0 or ::/0 — unrestricted SSH is not allowed."
  }
}
