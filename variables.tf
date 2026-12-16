variable "lb_backend_address_pool_addresses" {
  description = <<EOT
Map of lb_backend_address_pool_addresses, attributes below
Required:
    - backend_address_pool_id
    - name
Optional:
    - backend_address_ip_configuration_id
    - ip_address
    - virtual_network_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    backend_address_pool_id             = string
    name                                = string
    backend_address_ip_configuration_id = optional(string)
    ip_address                          = optional(string)
    virtual_network_id                  = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.lb_backend_address_pool_addresses : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.lb_backend_address_pool_addresses : (
        can(regex("^(/[^/]+/[^/]+)+$", v.backend_address_pool_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.lb_backend_address_pool_addresses : (
        v.virtual_network_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.virtual_network_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.lb_backend_address_pool_addresses : (
        v.backend_address_ip_configuration_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.backend_address_ip_configuration_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

