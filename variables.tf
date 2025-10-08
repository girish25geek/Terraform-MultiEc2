variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" {
  type    = string
  default = "terraform-user"
}

variable "key_name" {
  type = string
  default = "terraform-user"
}

# List of EC2 instances to create
variable "instances" {
  type = list(object({
    name          = string
    ami           = string
    instance_type = string
    subnet_cidr   = string
    ssh_cidr      = string
    http_cidr     = string
  }))
}
