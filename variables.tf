variable "lb_backend_address_pool_lookup" {
  description = <<EOT
Map of lb_backend_address_pool_lookup, attributes below
Required:
    - loadbalancer_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    loadbalancer_id = string
    name            = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.lb_backend_address_pool_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.loadbalancer_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

