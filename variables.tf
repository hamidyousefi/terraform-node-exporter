variable "node_exporter_version" {
  type        = string
  description = "node_exporter release version"
  default     = "1.10.2"
}

variable "arch" {
  type        = string
  description = "Release arch: amd64 or arm64"
}

variable "listen_address" {
  type        = string
  description = "Address node_exporter binds on port 9100"
}
