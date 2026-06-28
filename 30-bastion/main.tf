module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  ami = data.aws_ami.joindevops

  name = local.resource_name
  vpc_security_group_ids = [local.bastion_sg_id]

  instance_type = "t3.micro"
  
  subnet_id     = local.public_subnet_id

  tags = merge(
    var.common_tags,
    var.bastion_tags,
    {
        name = local.resource_name
    }
  )
}