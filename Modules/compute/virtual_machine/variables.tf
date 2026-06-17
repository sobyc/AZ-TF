variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "vm_size" {
  description = "Size of the VM"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Admin username for VM"
  type        = string
  default     = "azureuser"
}

variable "disable_password_authentication" {
  description = "Disable password authentication"
  type        = bool
  default     = true
}

variable "public_key_data" {
  description = "SSH public key data"
  type        = string
  default     = ""
}

variable "network_interface_ids" {
  description = "List of network interface IDs"
  type        = list(string)
}

variable "os_disk_caching" {
  description = "OS disk caching type"
  type        = string
  default     = "ReadWrite"
}

variable "os_disk_storage_account_type" {
  description = "OS disk storage account type"
  type        = string
  default     = "Premium_LRS"
}

variable "publisher" {
  description = "Publisher of the image"
  type        = string
  default     = "Canonical"
}

variable "offer" {
  description = "Offer of the image"
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "sku" {
  description = "SKU of the image"
  type        = string
  default     = "22_04-lts-gen2"
}

variable "image_version" {
  description = "Version of the image"
  type        = string
  default     = "Latest"
}

variable "availability_set_id" {
  description = "ID of the availability set"
  type        = string
  default     = null
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = null
}

variable "encryption_at_host_enabled" {
  description = "Enable encryption at host for the VM"
  type        = bool
  default     = false
}

variable "dedicated_host_id" {
  description = "ID of the dedicated host for VM placement"
  type        = string
  default     = null
}

variable "computer_name" {
  description = "Computer name for the VM"
  type        = string
  default     = null
}

variable "user_data" {
  description = "Base64 encoded user data script"
  type        = string
  default     = null
}

variable "patch_mode" {
  description = "Patch mode for VM (AutomaticByPlatform, ImageDefault, Manual)"
  type        = string
  default     = "ImageDefault"
}

variable "patch_assessment_mode" {
  description = "Patch assessment mode (AutomaticByPlatform, ImageDefault)"
  type        = string
  default     = "ImageDefault"
}

variable "virtual_machine_scale_set_id" {
  description = "ID of the virtual machine scale set"
  type        = string
  default     = null
}

variable "vm_priority" {
  description = "VM priority (Regular, Spot)"
  type        = string
  default     = "Regular"
}

variable "eviction_policy" {
  description = "Eviction policy for Spot VMs (Deallocate, Delete)"
  type        = string
  default     = null
}

variable "os_disk_encryption_set_id" {
  description = "Disk encryption set ID for OS disk encryption"
  type        = string
  default     = null
}

variable "common_tags" {
  description = "Common tags for resources"
  type        = map(string)
  default     = {}
}
