variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vmss_name" {
  description = "Name of the VM Scale Set"
  type        = string
}

variable "instance_count" {
  description = "Number of instances"
  type        = number
  default     = 2
  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 1000
    error_message = "Instance count must be between 1 and 1000."
  }
}

variable "vm_size" {
  description = "Size of VMs in the scale set"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "subnet_id" {
  description = "Subnet ID for VM deployment"
  type        = string
}

variable "admin_username" {
  description = "Admin username"
  type        = string
  default     = "azureuser"
}

variable "public_key_data" {
  description = "SSH public key data"
  type        = string
  default     = ""
}

variable "publisher" {
  description = "Image publisher"
  type        = string
  default     = "Canonical"
}

variable "offer" {
  description = "Image offer"
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "sku" {
  description = "Image SKU"
  type        = string
  default     = "22_04-lts-gen2"
}

variable "image_version" {
  description = "Image version"
  type        = string
  default     = "Latest"
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
