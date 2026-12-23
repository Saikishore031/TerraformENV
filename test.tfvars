name_tag         = "testec3"
aws_region       = "us-east-1"
ami              = "ami-0c02fb55956c7d316"
instance_type    = "t2.micro"

# REQUIRED: Set ssh_allowed_cidr to your organisation's known IP ranges.
# Example: ["203.0.113.10/32"] for a specific IP, ["10.0.0.0/8"] for an internal VPN.
# NEVER set to ["0.0.0.0/0"] — that is the misconfiguration being fixed here.
ssh_allowed_cidr = []
