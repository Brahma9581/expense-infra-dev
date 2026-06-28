module "my_sql_sg" {
    source = "git::https://github.com/Brahma9581/terraform-aws-security-group.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    sg_name = "mysql"
    common_tags = var.common_tags
    vpc_id = local.vpc_id
    sg_tags = var.mysql_sg_tags

}

module "backend_sg" {
    source = "git::https://github.com/Brahma9581/terraform-aws-security-group.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    sg_name = "backend"
    common_tags = var.common_tags
    vpc_id = local.vpc_id
    sg_tags = var.backend_sg_tags

}

module "frontend_sg" {
    source = "git::https://github.com/daws-81s/terraform-aws-security-group.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    sg_name = "frontend"
    vpc_id = local.vpc_id
    common_tags = var.common_tags
    sg_tags = var.frontend_sg_tags
}

module "bastion_sg" {
    source = "git::https://github.com/daws-81s/terraform-aws-security-group.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    sg_name = "bastion"
    vpc_id = local.vpc_id
    common_tags = var.common_tags
    sg_tags = var.bastion_sg_tags
}
