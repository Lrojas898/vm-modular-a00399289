variable "project_name" {
  description = "Friendly project name for tagging"
  type        = string
  default     = "vm-modular"
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure location where resources will be created"
  type        = string
  default     = "eastus"
}

variable "vm_name" {
  description = "The name of the virtual machine"
  type        = string
  default     = "learning-vm"
}

variable "vm_size" {
  description = "The size/sku for the Azure virtual machine"
  type        = string
  default     = "Standard_B1s"
}

variable "allow_ssh_from_cidrs" {
  description = "List of CIDR blocks allowed to access SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enable_public_ip" {
  description = "Whether to assign a public IP to the virtual machine"
  type        = bool
  default     = true
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "rg-vm-modular"
}

variable "virtual_network_cidr" {
  description = "CIDR for the Azure Virtual Network"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR for the Azure Subnet"
  type        = string
  default     = "10.10.1.0/24"
}

variable "default_username" {
  description = "Default username to create on the VM (educational)"
  type        = string
  default     = "devuser"
}

variable "default_password" {
  description = "Default password for the user (educational). Change in prod!"
  type        = string
  default     = "DevOps!1234"
  sensitive   = true
}

variable "additional_tags" {
  description = "Additional tags to add to resources"
  type        = map(string)
  default     = {}
}