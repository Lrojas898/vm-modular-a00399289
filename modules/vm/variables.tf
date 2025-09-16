variable "resource_group_name" {
  description = "Azure Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure location"
  type        = string
}

variable "vm_name" {
  description = "The name of the virtual machine"
  type        = string
}

variable "vm_size" {
  description = "The size for the Azure VM"
  type        = string
}

variable "vnet_cidr" {
  description = "VNet CIDR"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR"
  type        = string
}

variable "allow_ssh_from_cidrs" {
  description = "List of CIDR blocks allowed to access SSH"
  type        = list(string)
}

variable "enable_public_ip" {
  description = "Whether to assign a public IP to the virtual machine"
  type        = bool
}

variable "default_username" {
  description = "Default username to create on the VM"
  type        = string
}

variable "default_password" {
  description = "Default password for the user"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags to assign to the virtual machine"
  type        = map(string)
  default     = {}
}