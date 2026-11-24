variable "virtual_network" {
  description = "A mapping of virtual network names to their properties."
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
