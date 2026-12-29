> **Note:** This module version requires `hashicorp/google >= 5.0.0` (needed for `ssl_mode`, `edition`, and PostgreSQL `point_in_time_recovery_enabled`). Existing consumers pinned to older module tags are unaffected.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_google"></a> [google](#requirement\_google) | >= 5.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_google"></a> [google](#provider\_google) | >= 5.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [google_compute_global_address.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_global_address) | resource |
| [google_monitoring_alert_policy.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/monitoring_alert_policy) | resource |
| [google_sql_database.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/sql_database) | resource |
| [google_sql_database_instance.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/sql_database_instance) | resource |
| [google_monitoring_notification_channel.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/data-sources/monitoring_notification_channel) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_alert_policies"></a> [alert\_policies](#input\_alert\_policies) | n/a | <pre>list(object({<br/>    display_name = string<br/>    conditions = list(object({<br/>      display_name     = string<br/>      metric_type      = string # https://cloud.google.com/sql/docs/mysql/admin-api/metrics<br/>      duration         = string<br/>      threshold_value  = string<br/>      alignment_period = string<br/>    }))<br/>  }))</pre> | `[]` | no |
| <a name="input_authorized_networks"></a> [authorized\_networks](#input\_authorized\_networks) | n/a | <pre>list(object({<br/>    net_name = string<br/>    ip       = string<br/>  }))</pre> | `[]` | no |
| <a name="input_database_instance_name"></a> [database\_instance\_name](#input\_database\_instance\_name) | n/a | `string` | n/a | yes |
| <a name="input_database_tier"></a> [database\_tier](#input\_database\_tier) | n/a | `string` | `"db-f1-micro"` | no |
| <a name="input_database_version"></a> [database\_version](#input\_database\_version) | n/a | `string` | n/a | yes |
| <a name="input_deletion_protection"></a> [deletion\_protection](#input\_deletion\_protection) | n/a | `bool` | `true` | no |
| <a name="input_disk_type"></a> [disk\_type](#input\_disk\_type) | n/a | `string` | `"PD_SSD"` | no |
| <a name="input_edition"></a> [edition](#input\_edition) | Cloud SQL edition: ENTERPRISE or ENTERPRISE\_PLUS (requires google provider >= 5) | `string` | `null` | no |
| <a name="input_enable_backup"></a> [enable\_backup](#input\_enable\_backup) | n/a | `bool` | `false` | no |
| <a name="input_ipv4_enabled"></a> [ipv4\_enabled](#input\_ipv4\_enabled) | Assign a public IPv4 address to the instance | `bool` | `true` | no |
| <a name="input_network_id"></a> [network\_id](#input\_network\_id) | n/a | `string` | n/a | yes |
| <a name="input_network_name"></a> [network\_name](#input\_network\_name) | n/a | `string` | n/a | yes |
| <a name="input_network_prefix_length"></a> [network\_prefix\_length](#input\_network\_prefix\_length) | n/a | `number` | `24` | no |
| <a name="input_point_in_time_recovery_enabled"></a> [point\_in\_time\_recovery\_enabled](#input\_point\_in\_time\_recovery\_enabled) | Enable point-in-time recovery (PostgreSQL) | `bool` | `null` | no |
| <a name="input_project"></a> [project](#input\_project) | n/a | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | n/a | `string` | n/a | yes |
| <a name="input_sql_database_name"></a> [sql\_database\_name](#input\_sql\_database\_name) | n/a | `string` | n/a | yes |
| <a name="input_ssl_mode"></a> [ssl\_mode](#input\_ssl\_mode) | ALLOW\_UNENCRYPTED\_AND\_ENCRYPTED \| ENCRYPTED\_ONLY \| TRUSTED\_CLIENT\_CERTIFICATE\_REQUIRED (requires google provider >= 5) | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_database_instance_name"></a> [database\_instance\_name](#output\_database\_instance\_name) | n/a |
| <a name="output_database_instance_private_ip"></a> [database\_instance\_private\_ip](#output\_database\_instance\_private\_ip) | n/a |
| <a name="output_database_name"></a> [database\_name](#output\_database\_name) | n/a |
| <a name="output_google_compute_global_address_name"></a> [google\_compute\_global\_address\_name](#output\_google\_compute\_global\_address\_name) | n/a |
| <a name="output_server_ca_cert"></a> [server\_ca\_cert](#output\_server\_ca\_cert) | PEM-encoded server CA certificate of the Cloud SQL instance |
