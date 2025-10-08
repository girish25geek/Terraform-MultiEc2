output "instances_public_ips" {
  value = { for name, mod in module.ec2_instances : name => mod.public_ip }
}

output "instances_ids" {
  value = { for name, mod in module.ec2_instances : name => mod.instance_id }
}
