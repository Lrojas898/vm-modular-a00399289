locals {
  common_tags = merge({
    Name        = var.vm_name
    Project     = var.project_name
    Environment = var.environment
  }, var.additional_tags)
}

module "vm" {
  source = "./modules/vm"

  resource_group_name   = var.resource_group_name
  location              = var.location
  vm_name               = var.vm_name
  vm_size               = var.vm_size
  vnet_cidr             = var.virtual_network_cidr
  subnet_cidr           = var.subnet_cidr
  allow_ssh_from_cidrs  = var.allow_ssh_from_cidrs
  enable_public_ip      = var.enable_public_ip
  default_username      = var.default_username
  default_password      = var.default_password
  tags                  = local.common_tags
}