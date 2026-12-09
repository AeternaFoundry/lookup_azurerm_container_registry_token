variable "container_registry_token_lookup" {
  description = <<EOT
Map of container_registry_token_lookup, attributes below
Required:
    - container_registry_name
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    container_registry_name = string
    name                    = string
    resource_group_name     = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_registry_token_lookup : (
        can(regex("^[a-zA-Z][a-zA-Z0-9-]{4,48}$", v.name))
      )
    ])
    error_message = "must match ^[a-zA-Z][a-zA-Z0-9-]{4,48}$"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_token_lookup : (
        (can(regex("^[a-zA-Z0-9]+$", v.container_registry_name))) && (length(v.container_registry_name) >= 5 && length(v.container_registry_name) <= 50)
      )
    ])
    error_message = "all of: alpha numeric characters only are allowed; must be between 5 and 50 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_token_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_token_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_token_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_token_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

