variable "name" {
  type    = string
  default = "vnet-example-basic"
}

variable "resource_group_name" {
  type    = string
  default = "rg-example-basic"
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "example"
  }
}
