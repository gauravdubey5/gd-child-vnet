variable "virtual_network" {
  description = "A list of Virtual Networks to create."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
variable "name" {
  description = "The name of the Virtual Network. Must be between 2 and 64 characters."
  type        = string

  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 64
    error_message = "Virtual Network name must be between 2 and 64 characters."
  }
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Virtual Network."
  type        = string
}

variable "location" {
  description = "The location/region where the Virtual Network is created."
  type        = string
}

variable "address_space" {
  description = "The address space that is used the virtual network. You can supply more than one address space."
  type        = list(string)

  validation {
    condition     = length(var.address_space) > 0
    error_message = "At least one address space CIDR block must be specified."
  }
}

variable "dns_servers" {
  description = "List of IP addresses of DNS servers. Leave empty to use Azure provided default DNS."
  type        = list(string)
  default     = []
}

variable "ddos_protection_plan_id" {
  description = "The ID of DDoS Protection Plan associated with the Virtual Network, if any."
  type        = string
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}
