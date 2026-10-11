resource "cloudflare_zone_dns_settings" "zone_dns_settings" {
  for_each = var.zone_dns_settings

  zone_id             = each.value.zone_id
  flatten_all_cnames  = each.value.flatten_all_cnames
  foundation_dns      = each.value.foundation_dns
  internal_dns        = each.value.internal_dns
  multi_provider      = each.value.multi_provider
  nameservers         = each.value.nameservers
  ns_ttl              = each.value.ns_ttl
  secondary_overrides = each.value.secondary_overrides
  soa                 = each.value.soa
  zone_mode           = each.value.zone_mode
}

