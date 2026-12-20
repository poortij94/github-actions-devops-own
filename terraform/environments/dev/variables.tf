
variable "resource_group_name" {
  description = "Resource group"
  type        = string
}


variable "location"
{
description = "location"
  type        = string
}

variable "subscription_id"
{
description = "subscription id"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string

}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "terraform-practice"
}
