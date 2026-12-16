variable "bot_connections" {
  description = <<EOT
Map of bot_connections, attributes below
Required:
    - bot_name
    - client_id
    - client_secret (or both of the two fields below)
    - client_secret_key_vault_id (with client_secret_key_vault_secret_name, reads client_secret from Key Vault instead)
    - client_secret_key_vault_secret_name (with client_secret_key_vault_id, reads client_secret from Key Vault instead)
    - location
    - name
    - resource_group_name
    - service_provider_name
Optional:
    - parameters
    - scopes
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    bot_name                            = string
    client_id                           = string
    client_secret                       = optional(string)
    client_secret_key_vault_id          = optional(string)
    client_secret_key_vault_secret_name = optional(string)
    location                            = string
    name                                = string
    resource_group_name                 = string
    service_provider_name               = string
    parameters                          = optional(map(string))
    scopes                              = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        v.client_secret != null || (v.client_secret_key_vault_id != null && v.client_secret_key_vault_secret_name != null)
      )
    ])
    error_message = "must set client_secret, or both client_secret_key_vault_id and client_secret_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        (v.client_secret_key_vault_id == null) == (v.client_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both client_secret_key_vault_id and client_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(v.bot_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(v.service_provider_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        length(v.client_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        v.client_secret == null || (length(v.client_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_connections : (
        v.scopes == null || (length(v.scopes) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

