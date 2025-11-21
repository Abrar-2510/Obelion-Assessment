variable "key_name" {
  description = "SSH Key name for EC2 instances"
  type        = string
}

variable "db_user" {
  description = "MySQL DB username"
  type        = string
}

variable "db_password" {
  description = "MySQL DB password"
  type        = string
}
