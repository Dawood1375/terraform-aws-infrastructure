moved {
  from = aws_vpc.main
  to   = module.vpc.aws_vpc.main
}

module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr    = "10.0.0.0/16"
  vpc_name    = "terraform-dev-vpc"
  environment = "dev"
}

module "subnets" {
  source = "../../modules/subnets"

  vpc_id                = module.vpc.vpc_id
  public_subnet_cidr    = "10.0.1.0/24"
  private_subnet_cidr   = "10.0.2.0/24"
  private_subnet_2_cidr = "10.0.3.0/24"
  availability_zone_2   = "ap-south-1b"
  availability_zone     = "ap-south-1a"
  environment           = "dev"
}

module "igw" {
  source = "../../modules/igw"

  vpc_id      = module.vpc.vpc_id
  environment = "dev"
}

module "route_tables" {
  source = "../../modules/route-tables"

  vpc_id              = module.vpc.vpc_id
  igw_id              = module.igw.igw_id
  public_subnet_id    = module.subnets.public_subnet_id
  private_subnet_id   = module.subnets.private_subnet_id
  private_subnet_2_id = module.subnets.private_subnet_2_id
  environment         = "dev"
}

module "security_groups" {
  source = "../../modules/security-groups"

  vpc_id      = module.vpc.vpc_id
  environment = "dev"
}

module "ec2" {
  source = "../../modules/ec2"

  ami_id            = data.aws_ami.amazon_linux.id
  instance_type     = "t3.micro"
  subnet_id         = module.subnets.public_subnet_id
  security_group_id = module.security_groups.web_security_group_id
  key_name          = "terraform-dev-key"
  environment       = "dev"
}

module "private_ec2" {
  source = "../../modules/private-ec2"

  ami_id            = data.aws_ami.amazon_linux.id
  instance_type     = "t3.micro"
  subnet_id         = module.subnets.private_subnet_id
  security_group_id = module.security_groups.private_security_group_id
  key_name          = "terraform-dev-key"
  environment       = "dev"
}

module "rds" {
  source = "../../modules/rds"

  environment = "dev"

  private_subnet_ids = [
    module.subnets.private_subnet_id,
    module.subnets.private_subnet_2_id
  ]

  rds_security_group_id = module.security_groups.rds_security_group_id
  db_password           = var.db_password
}
