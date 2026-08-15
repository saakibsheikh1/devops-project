output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.load_balancer.alb_dns_name
}

output "alb_id" {
  description = "ID of the Application Load Balancer"
  value       = module.load_balancer.alb_id
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.network.vpc_id
}

output "ec2_instance_id" {
  description = "ID of the application EC2 instance"
  value       = module.compute.instance_id
}
