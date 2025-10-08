provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

# Loop through instances and create module per item
module "ec2_instances" {
  source = "./modules/ec2-instance"

  for_each = { for idx, inst in var.instances : inst.name => inst }

  name             = each.value.name
  ami              = each.value.ami
  instance_type    = each.value.instance_type
  subnet_cidr      = each.value.subnet_cidr
  ssh_cidr         = each.value.ssh_cidr
  http_cidr        = each.value.http_cidr
  availability_zone= "${var.aws_region}a"
  key_name         = var.key_name
}
