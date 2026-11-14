variable "vnet_name" {
  type        = string
  description = "Virtual Network Name"
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group Name"
}

variable "address_space" {
  type        = list(string)
  description = "Address Space CIDRs"
}

variable "subnets" {
  type = map(object({
    cidr_block           = string
    service_endpoints    = optional(list(string), [])
    enforce_private_link = optional(bool, false)
  }))
  description = "Map of subnets managed via for_each"
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Tags"
  default     = {}
}
