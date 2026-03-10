variable "name_function" {
  type        = string
  description = "Name Function"
}

variable "location" {
  type        = string
  default     = "West Europe"
  description = "Location"
}

variable "admin_username" {
  type        = string
  default     = "adminuser"
  description = "Admin username for the VM"
}

variable "admin_password" {
  type        = string
  default     = "Password1234!"
  description = "Admin password for the VM"
}