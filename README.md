# terraform-node-exporter

Terraform module that renders a cloud-config document to install and run [Prometheus node_exporter](https://github.com/prometheus/node_exporter) on an instance via user-data.

It does not create AWS resources. Merge the `cloud_config` output into a `cloudinit_config` (or similar) on the target host.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5 |

## Usage

```hcl
module "node_exporter_bastion" {
  source = "git::https://github.com/hamidyousefi/terraform-node-exporter.git?ref=v1.0.0"

  node_exporter_version = "1.10.2"
  arch                  = "arm64"
  listen_address        = "10.0.255.240"
}

module "bastion" {
  source = "git::https://github.com/hamidyousefi/terraform-bastion.git?ref=v1.0.0"

  # ...
  node_exporter_cloud_config = module.node_exporter_bastion.cloud_config
}
```

Pin the module with `?ref=` (tag or commit). Prefer tags for production.

SSH source example:

```hcl
source = "git::ssh://git@github.com/hamidyousefi/terraform-node-exporter.git?ref=v1.0.0"
```

## What it produces

A cloud-config that:

- Downloads the matching node_exporter release for `arch` / `node_exporter_version`
- Creates a system user/group `node_exporter`
- Installs the binary to `/usr/local/bin/node_exporter`
- Enables a systemd unit listening on `${listen_address}:9100`

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| node_exporter_version | node_exporter release version | `string` | `"1.10.2"` | no |
| arch | Release arch: `amd64` or `arm64` | `string` | n/a | yes |
| listen_address | Address node_exporter binds on port 9100 | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| cloud_config | Cloud-config document to merge into instance user-data via `cloudinit_config` |

## Notes

- Open port `9100` on the host security group only to scrapers (e.g. Prometheus).
- `listen_address` should usually be the instance private IP, not `0.0.0.0`, unless you intentionally expose the exporter more broadly.
- Pair with modules such as [terraform-bastion](https://github.com/hamidyousefi/terraform-bastion) or [terraform-prometheus](https://github.com/hamidyousefi/terraform-prometheus) that accept a merged cloud-config input.
