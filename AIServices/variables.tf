variable "workspace_id" {
  type        = string
  description = "Required. The resource ID of the Log Analytics Workspace for diagnostics."
}

variable "subnet_id" {
  type        = string
  description = "Required. The resource ID of the subnet for the private endpoint."
}

variable "private_dns_zone_ids" {
  type        = list(string)
  description = "Required. List of private DNS zone resource IDs for the OpenAI private endpoint."
}
