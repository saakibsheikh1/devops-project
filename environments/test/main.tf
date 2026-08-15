module "network" {
  source = "../../modules/network"

  name        = "sakib-devops"
  environment = "test"
  vpc_cidr    = "10.0.0.0/16"
}
#------------------------------------------#
module "security" {
  source = "../../modules/security"

  name        = "sakib-devops"
  environment = "test"

  vpc_id = module.network.vpc_id

  app_port = 80
}
#-----------------------------------------#
module "compute" {
  source = "../../modules/compute"

  name        = "sakib-devops"
  environment = "test"

  ami_id        = "ami-07e5ce642bbc48c0d"
  instance_type = "t3.micro"

  subnet_id = module.network.private_subnet_ids[0]

  security_group_ids = [
    module.security.app_security_group_id
  ]

  key_name = "blue - green key"

  associate_public_ip = false

  user_data = <<-EOF
#!/bin/bash
set -eux

exec > >(tee /var/log/user-data.log | logger -t user-data -s 2>/dev/console) 2>&1

rm -rf /var/lib/apt/lists/*
apt-get clean

while ! apt-get update; do
    echo "Waiting for apt repositories..."
    sleep 10
done

while ! DEBIAN_FRONTEND=noninteractive apt-get install -y nginx; do
    echo "Refreshing package lists..."
    rm -rf /var/lib/apt/lists/*
    apt-get clean
    apt-get update
    sleep 10
done

systemctl enable nginx
systemctl restart nginx

echo "VERSION: BLUE" > /var/www/html/index.html

echo "Nginx bootstrap completed."
EOF
}
#----------------------------------------------------------------#
module "load_balancer" {
  source = "../../modules/load-balancer"

  name        = "sakib-devops"
  environment = "test"

  vpc_id = module.network.vpc_id

  public_subnet_ids = module.network.public_subnet_ids

  security_group_ids = [
    module.security.alb_security_group_id
  ]

  target_instance_id = module.compute.instance_id

  target_port       = 80
  health_check_path = "/"
}
#--------------------------------------------------------#
