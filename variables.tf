variable "subnet_nat_gateway_associations" {
  description = <<EOT
Map of subnet_nat_gateway_associations, attributes below
Required:
    - nat_gateway_id
    - subnet_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    nat_gateway_id = string
    subnet_id      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.subnet_nat_gateway_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnet_nat_gateway_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.nat_gateway_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

