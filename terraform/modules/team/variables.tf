variable "team_name" {
  type = string
}

variable "enable_1password" {
  type    = bool
  default = false
}

variable "enable_incidentio" {
  type    = bool
  default = false
}

variable "owner" {
  type = string
}

variable "type" {
  type    = string
  default = "feature"

  validation {
    condition     = contains(["feature", "sme"], var.type)
    error_message = "type must be \"feature\" or \"sme\"."
  }
}

variable "members" {
  type    = list(string)
  default = []
}