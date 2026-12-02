module "vpc" {
  source      = "../../module/vpc"
  env         = "dev"
  vpc_cidr    = "10.0.0.0/16"
  subnet_cidr = "10.0.1.0/24"
  subnet_az   = var.subnet_az
}

module "ec2" {
  source         = "../../module/ec2"
  ami_id         = "ami-07300d93018670078"
  instance_type  = "t3.micro"
  subnet_id      = module.vpc.subnet_id
  instance_count = 1
  env            = "dev"
}