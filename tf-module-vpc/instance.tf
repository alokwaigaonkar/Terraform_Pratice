module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"

  name = "single-instance"

  instance_type = "t3.micro"
  ami = "ami-0960c2f9139091f16"
  subnet_id     = module.vpc.public_subnets[0]
  vpc_security_group_ids = [module.vpc.default_security_group_id]

  tags = {
    Name = "Module-Project"
    Terraform   = "true"
    Environment = "dev"
  }
}


