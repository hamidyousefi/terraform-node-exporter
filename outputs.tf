output "cloud_config" {
  description = "Cloud-config document to merge into instance user-data via cloudinit_config"
  value = templatefile("${path.module}/templates/cloud-config.yaml.tftpl", {
    node_exporter_version = var.node_exporter_version
    arch                  = var.arch
    listen_address        = var.listen_address
  })
}
