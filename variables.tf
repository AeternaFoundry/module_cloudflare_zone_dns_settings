variable "zone_dns_settings" {
  description = <<EOT
Map of zone_dns_settings, attributes below
Required:
    - zone_id
Optional:
    - flatten_all_cnames
    - foundation_dns
    - internal_dns
    - multi_provider
    - nameservers
    - ns_ttl
    - secondary_overrides
    - soa
    - zone_mode
EOT

  type = map(object({
    zone_id            = string
    flatten_all_cnames = optional(bool)
    foundation_dns     = optional(bool)
    internal_dns = optional(object({
      reference_zone_id = optional(string)
    }))
    multi_provider = optional(bool)
    nameservers = optional(object({
      nameserver_set_id = optional(string)
      ns_set            = optional(number)
      type              = string
    }))
    ns_ttl              = optional(number)
    secondary_overrides = optional(bool)
    soa = optional(object({
      expire  = optional(number)
      min_ttl = optional(number)
      mname   = optional(string)
      refresh = optional(number)
      retry   = optional(number)
      rname   = optional(string)
      ttl     = optional(number)
    }))
    zone_mode = optional(string)
  }))
}

